import Component from '@glimmer/component';
import { tracked } from '@glimmer/tracking';
import { service } from '@ember/service';
import { htmlSafe } from '@ember/template';
import type { TOC } from '@ember/component/template-only';
import CanonButton from 'delphicanon/components/canon-button';
import { IconSvg } from 'delphitools-v2/components/icon';
import type SidebarService from 'delphitools-v2/services/sidebar';

// Toolitykit's own tapes: CSS patterns, no image files
const stripes = (...colours: string[]) => {
	const step = 100 / colours.length;
	const stops = colours
		.map((c, i) => `${c} ${i * step}% ${(i + 1) * step}%`)
		.join(', ');
	return `linear-gradient(to bottom, ${stops})`;
};

const diagonal = (a: string, b: string, size = 18) =>
	`repeating-linear-gradient(135deg, ${a} 0 ${size}px, ${b} ${size}px ${size * 2}px)`;

const dots = (dot: string, ground: string) =>
	`radial-gradient(circle at 50% 50%, ${dot} 0 6px, transparent 7px) 0 0 / 24px 24px, ${ground}`;

const TAPES: string[] = [
	diagonal('#4052D6', '#5A6BE8'),
	dots('#FFB59E', '#4052D6'),
	dots('#4052D6', '#9DF0C4'),
	diagonal('#FFB59E', '#FFDBCF', 14),
	diagonal('#9DF0C4', '#C8F0D8', 14),
	dots('#FFFFFF', '#A34FC2'),
	diagonal('#00838F', '#26A6B2', 12),
	stripes('#E0573F', '#E08A1E', '#B58E00', '#1E9E62', '#4052D6', '#A34FC2'),
	stripes('#5BCEFA', '#F5A9B8', '#FFFFFF', '#F5A9B8', '#5BCEFA'),
	stripes('#D60270', '#D60270', '#9B4F96', '#0038A8', '#0038A8'),
	stripes('#FCF434', '#FFFFFF', '#9C59D1', '#2C2C2C'),
];

const pick = (not = -1) => {
	const count = not < 0 ? TAPES.length : TAPES.length - 1;
	const index = Math.floor(Math.random() * count);
	return not >= 0 && index >= not ? index + 1 : index;
};

class Tape {
	@tracked index = pick();

	shuffle = () => {
		this.index = pick(this.index);
	};
}

const tape = new Tape();

const ShuffleButton = <template>
	<CanonButton
		class={{@class}}
		@kind="cell"
		@label="Shuffle"
		@icon={{component IconSvg name="shuffle"}}
		@onClick={{tape.shuffle}}
	/>
</template> satisfies TOC<{ Args: { class: string } }>;

export const TapeShuffle = <template>
	<ShuffleButton @class="dt-bar-shuffle" />
</template>;

export default class BandTape extends Component {
	@service declare sidebar: SidebarService;

	get index() {
		return tape.index;
	}

	get style() {
		return htmlSafe(`background: ${TAPES[this.index]}`);
	}

	<template>
		<div class="dt-tape" inert={{this.sidebar.open}}>
			<div class="dt-tape-art" style={{this.style}}></div>
			<ShuffleButton @class="dt-tape-shuffle" />
		</div>
	</template>
}
