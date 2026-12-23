/** Settings of the mapping tools (@gaialabs/analysis): npm run audit, names, merge, blocks. */
import * as core from '@gaialabs/core';
import { defineProject } from '@gaialabs/analysis';

export default defineProject({
    core,
    defaultRegion: 'jp',
    regions: {
        jp: {
            db: 'jp',
            rom: { env: 'ROM_PATH', fallback: 'rebuilt/Romancing SaGa (Japan) (Rev 1).sfc' },
            load: async () => (await import('./src/index.ts')).db,
        },
    },
    blocks: {
        // RS1's regroups (phase 5) were verified this way: references compared by address, ROM byte-identical
        tolerantReferences: true,
    },
});
