import { pageTitle } from 'ember-page-title';
import NOTICE from '../../NOTICE?raw';
import { SOURCE_URL } from 'delphitools-v2/lib/source';

const AGPL_URL = 'https://www.gnu.org/licenses/agpl-3.0.html';

<template>
	{{pageTitle "Licenses"}}

	<div class="dt-tool-page">
		<div class="dt-tool-body">
			<header class="dt-tool-header is-capped">
				<div class="dt-tool-heading">
					<h1>Licenses</h1>
					<p class="dt-tool-desc">
						Toolitykit is free software under the
						<a href={{AGPL_URL}} target="_blank" rel="noopener noreferrer">GNU
							Affero General Public License v3.0 or later</a>. The
						<a href={{SOURCE_URL}} target="_blank" rel="noopener noreferrer">source
							code</a>
						of this build is public. Third-party works and their licenses are
						listed below.
					</p>
				</div>
			</header>
			<pre class="dt-licenses-notice">{{NOTICE}}</pre>
		</div>
	</div>
</template>
