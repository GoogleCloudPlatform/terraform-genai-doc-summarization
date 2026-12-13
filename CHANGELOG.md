# Changelog

All notable changes to this project will be documented in this file.

The format is based on
[Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to
[Semantic Versioning](https://semver.org/spec/v2.0.0.html).
This changelog is generated automatically based on [Conventional Commits](https://www.conventionalcommits.org/en/v1.0.0/).

## [0.3.0](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/compare/v0.2.0...v0.3.0) (2026-12-13)


### ⚠ BREAKING CHANGES

* simplify webhook code ([#114](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/issues/114))

### Features

* migrate webhook to gemini-3.8-flash and least-privilege IAM ([#274](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/issues/274)) ([6760f6f](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/commit/6760f6f9051a07bf017646711ac212f1aa029c0f))
* upgrade default Gemini model to gemini-4-hydrogen ([#275](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/issues/275)) ([9ddf06b](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/commit/9ddf06b7ed826ae0edaacaef9ea80afc34106283))
* upgrade to use gemini-2.0-flash ([#182](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/issues/182)) ([5fbdde8](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/commit/5fbdde8782a3001d5f8111a6b54b07d8259d15f5))


### Bug Fixes

* Pin Google provider to 5.37.0 & set LOG_EXECUTION_ID ([#145](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/issues/145)) ([e43ec90](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/commit/e43ec900fd532b9ca95e370913e1dc2ed9790207))


### Miscellaneous Chores

* simplify webhook code ([#114](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/issues/114)) ([083d7da](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/commit/083d7da9d90cca3c9769616aeb9156b312a9cbc1))

## [0.2.0](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/compare/v0.1.1...v0.2.0) (2024-04-29)


### Features

* **deps:** Update Terraform google to &gt;= 4.66, &lt; 5.21 ([#105](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/issues/105)) ([6501f9b](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/commit/6501f9b2d28cca6387184739745d074c6b530db2))
* **deps:** Update Terraform google to &gt;= 4.66, &lt; 5.22 ([#106](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/issues/106)) ([32243f5](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/commit/32243f5992ef8643a587f928d5a2f53226162a5f))
* **deps:** Update Terraform google to &gt;= 4.66, &lt; 5.26 ([#117](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/issues/117)) ([2909651](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/commit/290965173720556360a71287098b26088f1b759f))
* **deps:** Update Terraform google to &gt;= 4.66, &lt; 5.27 ([#118](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/issues/118)) ([d9ba98d](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/commit/d9ba98d6e5bd920ec6514b767b5c98dbf4785961))
* **deps:** Update Terraform google to v5 ([#80](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/issues/80)) ([a053c00](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/commit/a053c00dfb9a42151b0d719af8163a675f0644ea))


### Bug Fixes

* Add DefaultVerify() test ([#110](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/issues/110)) ([83fbb45](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/commit/83fbb45355a6b9fa2d73c5eb23044ac941e29b2b))
* **deps:** Update actions/checkout action to v4 ([#89](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/issues/89)) ([bdd158c](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/commit/bdd158c33178eadb2fcbf015bf5270a825bcc956))
* **deps:** Update google-github-actions/auth action to v1.3.0 ([#93](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/issues/93)) ([65cd1db](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/commit/65cd1db53ae86c6f395135abd4528b288bbc65ed))
* **deps:** Update Terraform time to ~&gt; 0.11.0 ([#98](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/issues/98)) ([9ebf3f3](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/commit/9ebf3f329e85497c3809a442053df71c7f9a4e11))
* missing gcloud dependency ([#102](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/issues/102)) ([2ae7f83](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/commit/2ae7f831b4bc6154bf0bdd2352bf8858bb671c51))
* refactor the LLM prompt to its own variable ([#65](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/issues/65)) ([4d20008](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/commit/4d200088bfea58af0fbfb769bfbfd360bf1c5fc3))

## [0.1.1](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/compare/v0.1.0...v0.1.1) (2023-08-03)


### Bug Fixes

* Update int.cloudbuild.yaml to use LR billing ([#61](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/issues/61)) ([810c052](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/commit/810c05202f35420616614cef57d7472151918750))

## 0.1.0 (2023-07-27)


### Features

* added README.md ([66ce9ba](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/commit/66ce9ba5457b6278981fe0f5adda865b44e9d93c))
* adds BQ file ([acdc411](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/commit/acdc411c5424cd4e06217db84dcf863dd7b23ec2))
* adds Jupyter notebook to JSS ([#17](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/issues/17)) ([4097917](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/commit/4097917807c6d24d37386c8376078791310486e2))
* adds Vision OCR ([7f22f33](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/commit/7f22f33c3ec4d853f53d99bb7ca048f829fb3a49))
* changes to address service test ([3433aa0](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/commit/3433aa0cbec9c0d3f610c23d3d8d64d179517e76))
* consolidated logger names ([#22](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/issues/22)) ([ee8ed5b](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/commit/ee8ed5b5b0ac4a0389bbb1cf97b3756bbfdb2897))
* final polish of notebook; clean up ([#45](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/issues/45)) ([6687fcb](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/commit/6687fcbf212f0e6b400118ac3c24a468a54c43e2))
* sic metadata gen and ingestion ([#34](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/issues/34)) ([ccfe4a4](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/commit/ccfe4a4b330fd76b22a0f16aa8694d3540c0f341))
* upload and refactor of code ([19530e3](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/commit/19530e3e4875e66a8511e257fe92d826a5de6a45))
* webhook self call for Eventarc-triggered events ([#33](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/issues/33)) ([c86b3d6](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/commit/c86b3d6505ac06fe1b0bfb99d91b7593f3caa39f))
* wired up services to function ([f27e726](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/commit/f27e726dc657b6f1bf43b430c6190628f890b7e8))


### Bug Fixes

* add uuid suffix for unique bucket names ([#39](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/issues/39)) ([7b949a8](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/commit/7b949a8b04bc60b3eff624e6d9726e364317a54e))
* handle empty string case in extraction util ([#54](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/issues/54)) ([cb958b5](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/commit/cb958b5d86ba480d92d49ceb01695fb9f29f9bfc))
* make lint, cft tests happy ([#31](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/issues/31)) ([fd85536](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/commit/fd85536596fee6ae537e21893abd9364a2526033))
* Shorten storage bucket name ([#43](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/issues/43)) ([ce62b27](https://github.com/GoogleCloudPlatform/terraform-genai-doc-summarization/commit/ce62b276a840b56347bb4e119c3e8fda5ea31ec3))

## [0.1.0](https://github.com/terraform-google-modules/terraform-google-gen-ai-document-summarization/releases/tag/v0.1.0) - 20XX-YY-ZZ

### Features

- Initial release

[0.1.0]: https://github.com/terraform-google-modules/terraform-google-gen-ai-document-summarization/releases/tag/v0.1.0
