import { readFileSync } from 'node:fs';
import path from 'node:path';

// The template supplies the title, recipe, original captures, and complete source.
export default function catalogMarkdown() {
  return (tree, file) => {
    const sections = [];
    let section;
    let example;
    for (const node of tree.children) {
      if (node.type === 'heading' && node.depth <= 2) {
        section = undefined;
        example = undefined;
        const title = node.children.map(child => child.value ?? '').join('');
        if (node.depth === 2 && ['Visual examples', 'Usage guide'].includes(title)) {
          const className = title === 'Visual examples' ? 'visual-examples' : 'usage-guide';
          section = { type: 'section', data: { hName: 'section', hProperties: { className, 'aria-label': title } }, children: [] };
          sections.push(section);
        }
      }
      if (!section) continue;
      if (section.data.hProperties.className === 'visual-examples' && node.type === 'heading' && node.depth === 3) {
        example = { type: 'section', data: { hName: 'section', hProperties: { className: 'visual-example' } }, children: [] };
        section.children.push(example);
      }
      (example ?? section).children.push(node);
    }
    tree.children = sections;
    function visit(node) {
      if (node.type === 'link') {
        const photo = node.children.length === 1 && node.children[0].type === 'image' && node.children[0].url === node.url;
        const capture = photo && node.url.match(/^(?:\.\.\/([a-z0-9-]+)\/)?captures\/([\w.-]+\.png)$/);
        if (capture) {
          const [source, entry, name] = capture;
          node.url = `${entry ? `../${entry}/` : ''}#capture-${name}`;
          const properties = { className: 'visual-photo' };
          const manifest = JSON.parse(readFileSync(path.resolve(file.dirname, path.dirname(source), 'manifest.json'), 'utf8'));
          if (manifest.captures.find(c => c.file === name)?.device === 'iPhone Duo') {
            properties.className += ' visual-duo';
            node.title = null;
          }
          if (node.title?.startsWith('Crop ')) {
            const [x, y, w, h] = node.title.slice(5).split(' ').map(Number);
            if (![x,y,w,h].every(Number.isFinite) || Math.min(x,y) < 0 || Math.min(w,h) <= 0 || x+w > 1.00001 || y+h > 1.00001) {
              throw new Error(`Invalid capture crop for ${source}: ${node.title}`);
            }
            const png = readFileSync(path.resolve(file.dirname, source));
            const ratio = png.readUInt32BE(16) * w / (png.readUInt32BE(20) * h);
            properties.className += ' visual-crop';
            properties.style = `aspect-ratio:${ratio};max-width:${ratio * 280}px;--zoom:${100/w}%;--left:${-100*x/w}%;--top:${-100*y/h}%`;
            node.title = null;
          }
          node.data = { ...node.data, hProperties: properties };
        }
        const sibling = node.url.match(/^\.\.\/([a-z0-9-]+)\/README\.md(#.*)?$/);
        if (sibling) node.url = `../${sibling[1]}/${sibling[2] ?? ''}`;
        if (/^[^:/]+\.swift$/.test(node.url)) node.url = '#swift-source';
      }
      for (const child of node.children ?? []) visit(child);
    }
    visit(tree);
  };
}
