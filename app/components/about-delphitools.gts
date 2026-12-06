import type { TOC } from '@ember/component/template-only';
import { on } from '@ember/modifier';
import { LinkTo } from '@ember/routing';
import ColourPaletteDialog from 'delphitools-v2/components/colour-palette-dialog';
import { SOURCE_URL } from 'delphitools-v2/lib/source';

export const BUILT_WITH: { name: string; url?: string; route?: string }[] = [
	{ name: 'Ember', url: 'https://emberjs.com' },
	{ name: 'Glimmer', url: 'https://github.com/glimmerjs/glimmer-vm' },
	{
		name: 'Embroider',
		url: 'https://github.com/embroider-build/embroider',
	},
	{ name: 'Vite', url: 'https://vite.dev' },
	{ name: 'Crayon', url: 'https://crayoncss.com' },
	{ name: 'MuPDF', url: 'https://mupdf.com' },
	{ name: 'Lucide', url: 'https://lucide.dev' },
];

const FONTS = [
	{
		name: 'Open Sans',
		by: 'Steve Matteson',
		url: 'https://fonts.google.com/specimen/Open+Sans',
	},
	{
		name: 'Iosevka',
		by: 'Renzhi Li',
		url: 'https://typeof.net/Iosevka/',
	},
	{
		name: 'DSEG',
		by: 'keshikan',
		url: 'https://www.keshikan.net/fonts-e.html',
	},
];

const closeDialog = (event: MouseEvent) =>
	(event.currentTarget as HTMLElement).closest('dialog')?.close();

const AboutBody: TOC<{ Element: HTMLDivElement }> = <template>
	<div class="dt-about-body" ...attributes>
		<div class="dt-about-lede">
			<p>
				Toolitykit is a collection of free tools for
				files, images, PDFs, colour, text and code. Every
				tool runs in your browser. Your files never leave
				your device, there are no accounts and nothing
				is tracked.
			</p>
		</div>

		<div class="dt-about-cols">
			<div>
				<h3>Source</h3>
				<p>
					<a
						href={{SOURCE_URL}}
						target="_blank"
						rel="noopener noreferrer"
					>
						Source code<span
							class="dt-sr-only"
						>(opens in new tab)</span>
					</a>
				</p>
			</div>
			<div>
				<h3>License</h3>
				<p>
					<LinkTo
						@route="licenses"
						{{on "click" closeDialog}}
					>AGPL-3.0-or-later</LinkTo>
				</p>
			</div>
		</div>

		<div class="dt-about-block">
			<h3>Palette</h3>
			<ColourPaletteDialog />
		</div>

		<div class="dt-about-block">
			<h3>Built with</h3>
			<div class="dt-chips">
				{{#each BUILT_WITH as |lib|}}
					{{#if lib.route}}
						<LinkTo
							@route={{lib.route}}
							{{on
								"click"
								closeDialog
							}}
						>{{lib.name}}</LinkTo>
					{{else if lib.url}}
						<a
							href={{lib.url}}
							target="_blank"
							rel="noopener noreferrer"
						>
							{{lib.name}}<span
								class="dt-sr-only"
							>(opens in new tab)</span>
						</a>
					{{else}}
						<span>{{lib.name}}</span>
					{{/if}}
				{{/each}}
			</div>
			<p class="dt-about-note">
				Plus
				<LinkTo
					@route="licenses"
					{{on "click" closeDialog}}
				>many more open source libraries</LinkTo>.
			</p>
		</div>

		<div class="dt-about-block">
			<h3>Fonts used</h3>
			<div class="dt-chips">
				{{#each FONTS as |font|}}
					<a
						href={{font.url}}
						target="_blank"
						rel="noopener noreferrer"
					>
						{{font.name}}
						·
						{{font.by}}<span
							class="dt-sr-only"
						>(opens in new tab)</span>
					</a>
				{{/each}}
			</div>
		</div>
	</div>
</template>;

export default AboutBody;
