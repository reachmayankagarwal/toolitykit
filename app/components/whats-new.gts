import Component from '@glimmer/component';
import { tracked } from '@glimmer/tracking';
import { fn } from '@ember/helper';
import { on } from '@ember/modifier';
import { guidFor } from '@ember/object/internals';
import { eq } from 'ember-truth-helpers';
import { LinkTo } from '@ember/routing';
import CanonButton from 'delphicanon/components/canon-button';
import CanonDialog from 'delphicanon/components/canon-dialog';
import Icon from 'delphitools-v2/components/icon';
import './whats-new.css';

const PILL_TEXT = 'welcome to Toolitykit!';

const SLIDES = [0, 1, 2];

export default class WhatsNew extends Component {
	@tracked slide = 0;
	@tracked revealed = false;
	@tracked isOpen = false;

	pillId = `${guidFor(this)}-pill`;
	titleId = `${guidFor(this)}-title`;

	open = (event: Event) => {
		(event.currentTarget as HTMLElement).focus();
		this.isOpen = true;
	};

	toggle = () => {
		this.revealed = !this.revealed;
	};

	get atStart() {
		return this.slide === 0;
	}

	get atEnd() {
		return this.slide === SLIDES.length - 1;
	}

	back = () => {
		this.slide = Math.max(0, this.slide - 1);
	};

	next = () => {
		this.slide = Math.min(SLIDES.length - 1, this.slide + 1);
	};

	closed = () => {
		this.isOpen = false;
		this.slide = 0;
	};

	<template>
		<button
			type="button"
			class="dt-hero-reveal"
			aria-label={{if
				this.revealed
				"Hide welcome"
				"Show welcome"
			}}
			aria-expanded={{if this.revealed "true" "false"}}
			aria-controls={{if this.revealed this.pillId}}
			{{on "click" this.toggle}}
		>
			<Icon @name="chevron-right" />
		</button>
		{{#if this.revealed}}
			<button
				type="button"
				id={{this.pillId}}
				class="dt-hero-pill"
				{{on "click" this.open}}
			>
				<Icon @name="party-popper" />
				{{PILL_TEXT}}
			</button>
		{{/if}}
		<CanonDialog
			class="dt-wn"
			@open={{this.isOpen}}
			@onClose={{this.closed}}
			aria-labelledby={{this.titleId}}
		>
			<:default>
				<h2
					class="dt-sr-only"
					id={{this.titleId}}
				>Welcome to Toolitykit</h2>
				<div class="dt-wn-slide">
					{{#if (eq this.slide 0)}}
						<img
							src="/onboarding/welcome.svg"
							width="1000"
							height="786"
							alt=""
							class="dt-wn-art"
						/>
						<p>
							Toolitykit is a box of
							free tools for files,
							images, PDFs, colour,
							text and code. Search
							for a tool, or drop a
							file on the box below
							to see every tool that
							can open it.
						</p>
					{{else if (eq this.slide 1)}}
						<img
							src="/onboarding/local.svg"
							width="1000"
							height="786"
							alt=""
							class="dt-wn-art"
						/>
						<p>
							Tools can be chained
							together with
							<LinkTo
								@route="workflows"
								class="dt-wn-link"
							>Workflows</LinkTo>,
							so a file can go from one
							step to the next, such as
							trimming a video, adding
							<LinkTo
								@route="tools.tool"
								@model="auto-subtitle"
								class="dt-wn-link"
							>subtitles</LinkTo>
							and exporting it.
						</p>
					{{else}}
						<img
							src="/onboarding/private.svg"
							width="1000"
							height="786"
							alt=""
							class="dt-wn-art"
						/>
						<p>
							Everything runs on your
							device. Your files are
							never uploaded, there are
							no accounts and nothing
							is tracked. Try typing a
							colour code into the box
							below.
						</p>
					{{/if}}
				</div>
				<div class="dt-wn-dots" aria-hidden="true">
					{{#each SLIDES as |index|}}
						<span
							class="dt-wn-dot
								{{if
									(eq
										index
										this.slide
									)
									'is-active'
								}}"
						></span>
					{{/each}}
				</div>
			</:default>
			<:footer as |close|>
				<CanonButton
					class="dt-wn-btn is-ghost"
					@text="Back"
					@disabled={{this.atStart}}
					@onClick={{this.back}}
				/>
				{{#if this.atEnd}}
					<CanonButton
						class="dt-wn-btn is-primary"
						@kind="primary"
						@text="let’s go"
						@onClick={{fn close ""}}
					/>
				{{else}}
					<CanonButton
						class="dt-wn-btn is-primary"
						@kind="primary"
						@text="Next"
						@onClick={{this.next}}
					/>
				{{/if}}
			</:footer>
		</CanonDialog>
	</template>
}
