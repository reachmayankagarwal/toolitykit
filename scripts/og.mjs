import { readFileSync, mkdirSync, writeFileSync } from 'node:fs';
import { join, dirname } from 'node:path';
import { fileURLToPath } from 'node:url';
import satori from 'satori';
import { Resvg } from '@resvg/resvg-js';
import { SITE_ORIGIN } from './site.mjs';

const root = join(dirname(fileURLToPath(import.meta.url)), '..');
const assets = join(root, 'assets/og');
const read = (f) => readFileSync(join(assets, f));

export const OG_SIZE = { width: 1200, height: 630 };

// Toolitykit palette
const SURFACE = '#FBF8FF';
const PRIMARY = '#4052D6';
const TITLE = '#1B1B21';
const SUB = '#46464F';
const PEACH = '#FFB59E';
const MINT = '#9DF0C4';

export const ogFonts = [
	{
		name: 'Quattro',
		data: read('quattro-italic-700.ttf'),
		weight: 700,
		style: 'normal',
	},
	{
		name: 'Quattro',
		data: read('quattro-italic-400.ttf'),
		weight: 400,
		style: 'normal',
	},
];

const h = (type, props = {}, children) => ({
	type,
	props: children === undefined ? props : { ...props, children },
});

const Frame = (children) =>
	h(
		'div',
		{
			style: {
				display: 'flex',
				flexDirection: 'column',
				justifyContent: 'flex-end',
				width: '100%',
				height: '100%',
				padding: '0 64px 48px',
				position: 'relative',
				backgroundColor: SURFACE,
				borderTop: `24px solid ${PRIMARY}`,
				fontFamily: 'Quattro',
			},
		},
		children,
	);

// the four-square mark, drawn with boxes so it needs no image file
const Mark = (size = 168) => {
	const cell = size * 0.42;
	const box = (background, radius, opacity = 1) =>
		h('div', {
			style: {
				width: cell,
				height: cell,
				borderRadius: radius,
				backgroundColor: background,
				opacity,
			},
		});
	return h(
		'div',
		{
			style: {
				position: 'absolute',
				right: 56,
				top: 56,
				display: 'flex',
				flexWrap: 'wrap',
				justifyContent: 'space-between',
				alignContent: 'space-between',
				width: size,
				height: size,
				padding: size * 0.06,
				borderRadius: size * 0.29,
				backgroundColor: PRIMARY,
			},
		},
		[
			box('#FFFFFF', cell * 0.31),
			box(PEACH, cell / 2),
			box(MINT, cell / 2),
			box('#FFFFFF', cell * 0.31, 0.55),
		],
	);
};

const Title = (text) => {
	const size =
		text.length <= 14
			? 104
			: text.length <= 20
				? 88
				: text.length <= 26
					? 68
					: 56;
	return h(
		'div',
		{
			style: {
				display: 'flex',
				fontSize: size,
				fontWeight: 700,
				color: TITLE,
				lineHeight: 1.1,
			},
		},
		text,
	);
};

const Subtitle = (text) =>
	h(
		'div',
		{
			style: {
				display: 'flex',
				marginTop: 22,
				fontSize: text.length <= 30 ? 40 : 34,
				fontWeight: 700,
				color: SUB,
				lineHeight: 1.2,
			},
		},
		text,
	);

const SiteUrl = () =>
	h(
		'div',
		{
			style: {
				display: 'flex',
				marginTop: 72,
				fontSize: 34,
				color: PRIMARY,
			},
		},
		`${SITE_ORIGIN.replace(/^https?:\/\//, '')}`,
	);

export const toolCard = (name) =>
	Frame([Mark(), Title(name), Subtitle('a free tool on Toolitykit'), SiteUrl()]);

export const siteCard = () =>
	Frame([
		Mark(),
		Title('Toolitykit'),
		Subtitle('Free tools that run in your browser. Files stay on your device.'),
		SiteUrl(),
	]);

export async function renderPng(element) {
	const svg = await satori(element, { ...OG_SIZE, fonts: ogFonts });
	return new Resvg(svg, {
		fitTo: { mode: 'width', value: OG_SIZE.width },
	})
		.render()
		.asPng();
}

if (import.meta.url === `file://${process.argv[1]}`) {
	const outDir = process.argv[2] ?? join(root, 'tmp/og');
	mkdirSync(outDir, { recursive: true });
	writeFileSync(
		join(outDir, 'px-to-rem.png'),
		await renderPng(toolCard('PX to REM')),
	);
	writeFileSync(join(outDir, 'site.png'), await renderPng(siteCard()));
	console.log('wrote', outDir);
}
