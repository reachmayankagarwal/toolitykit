import { SOURCE_URL, MUPDF_URL } from 'delphitools-v2/lib/source';
import './app-footer.css';

<template>
	<footer class="dt-footer">
		<a href={{SOURCE_URL}} target="_blank" rel="noopener noreferrer">Source
			code</a>
		<span>PDF engine:
			<a href={{MUPDF_URL}} target="_blank" rel="noopener noreferrer">MuPDF</a>,
			AGPL-3.0</span>
	</footer>
</template>
