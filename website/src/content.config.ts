import { defineCollection } from 'astro:content';
import { glob } from 'astro/loaders';
import { z } from 'astro/zod';

const catalog = defineCollection({
  loader: glob({
    base: new URL('../../catalog/', import.meta.url),
    pattern: '**/README.md',
    generateId: ({ data }) => String(data.id),
  }),
  schema: z.object({
    id: z.string(), title: z.string(), summary: z.string(), category: z.string(),
    family: z.string(), order: z.number(), kind: z.enum(['native', 'custom', 'observation']),
    demoMinIOS: z.string(), swiftFile: z.string(), view: z.string(),
    captureState: z.string().optional(), captureEnvironmentNotes: z.string().optional(),
    recordingVariants: z.array(z.object({id:z.string(), label:z.string(), durationSeconds:z.number(), code:z.string().optional(), versions:z.array(z.number()).optional()})).optional(),
    featuredOS: z.array(z.number()).optional(),
    compareVersions: z.boolean().default(false),
    oneChange: z.boolean().default(false),
    visualExamplesOS: z.number().int().optional(),
    featuredDevices: z.array(z.enum(['iphone', 'ipad'])).nonempty().optional(),
    comparisonNote: z.string().optional(),
    captureFocus: z.object({ x: z.number(), y: z.number(), width: z.number(), height: z.number() }).optional(),
    captureVariants: z.array(z.object({
      id: z.string(), label: z.string(), code: z.string().optional(),
      appearance: z.enum(['light', 'dark']).optional(),
      textSize: z.enum(['large', 'xxxLarge', 'accessibility3']).optional(),
      versions: z.array(z.number()).optional(),
      devices: z.array(z.enum(['iphone', 'ipad', 'duo'])).optional(),
      action: z.enum(['tap', 'longPress', 'tapSystemButton', 'swipeLeft']).optional(), readyLabel: z.string().optional(), actionLabel: z.string().min(1).optional(),
      keyboard: z.boolean().optional(), scroll: z.boolean().optional(),
      manual: z.boolean().optional(), manualReason: z.string().optional(),
    })).optional(),
    captureManual: z.boolean().optional(), captureManualReason: z.string().optional(), captureStoreKit: z.boolean().optional(),
    captureAction: z.enum(['tap', 'longPress']).optional(), captureReadyLabel: z.string().optional(), captureKeyboard: z.boolean().optional(), captureScroll: z.boolean().optional(),
    ownsNavigation: z.boolean().optional(), captureNavigation: z.boolean().optional(), captureStyle: z.enum(['screen', 'isolated']).optional(),
    apis: z.array(z.string()), tags: z.array(z.string()),
  }),
});
export const collections = { catalog };
