# Survey of PDL function documentation

Made 2026-12-26 by `run_survey.sh` with PDL 2.106, from 94 repositories.

The survey reads the default branch of each repository on GitHub, not the releases on CPAN. It shows whether a description exists, not whether it is correct.

For what has been committed since the last release, see [Commits after the latest tag](#commits-after-the-latest-tag).

| Functions | Count | Meaning |
|---|---:|---|
| pdldoc | 2315 | pdldoc lists it with a description (`=for ref`) |
| pdldoc-noref | 587 | pdldoc lists it without a description; the first sentence of its POD is used here |
| pod | 210 | has POD, but outside the headings pdldoc reads |
| code | 1755 | public sub or export with no POD of its own; includes internal helpers |
| total | 4867 | |

## No pdldoc hook (21)

No `pdlpp_postamble` or `pdldoc_add` in the build files, so installing them adds nothing to pdldoc.

PDL-DSP-Windows, PDL-Fit-ExpRate, PDL-Fit-OO, PDL-Graphics-Prima, PDL-IO-Arrow, PDL-IO-DuckDB, PDL-ML-Engine-LibTorch, PDL-ML-Engine-LiteRT, PDL-ML-Engine-MLPack, PDL-ML-Engine-ONNX, PDL-ML-Engine-TensorRT, PDL-ML-Engine-TensorRT-EdgeLLM, PDL-ML-Engine-XGBoost, PDL-ML-NDArray, PDL-ML-Token-SentencePiece, PDL-ML-Vector-FAISS, PDL-Parallel-MPI, PDL-Perldl2, PDL-SampleData, PDLx-FFI, perl5-PGPLOT

## Hook present, no function listed (13)

pdldoc reads `=head2` under `=head1 FUNCTIONS`, `METHODS`, `CONSTRUCTORS` or `OPERATORS`, and found none.

PDL-Filter, PDL-IO-GGUF, PDL-IO-ONNX, PDL-ML-A2A, PDL-ML-Agent, PDL-ML-Dataset, PDL-ML-Hub, PDL-ML-MCP, PDL-ML-Metrics, PDL-ML-Preprocess, PDL-ML-Quantize, PDL-ML-Token-Tokenisers, PDL-ML-Transformers

## Functions listed, none with a description (11)

No `=for ref` line.

PDL-Graphics-Prima, PDL-IO-Matlab, PDL-IO-Protobuf, PDL-IO-Safetensors, PDL-ML, PDL-ML-Gateway, PDL-ML-Serve, PDL-ML-Vision, PDL-Perldl2, PDL-SampleData, PDL-Transform-Proj4

## Odd names (4)

PDL::Doc splits `=head2 f($x, $y)` at the comma before it removes the parentheses, so `$y)` becomes another name of `f`. These are left out of the JSON.

PDL-IO-Protobuf: `$class` `$class_or_msg` `$dest` `$field` `%opts)`, PDL-IO-Safetensors: `[\%metadata])` `\%tensors`, PDL-ML: `$package` `%opts)` `\@extensions)` `%opts)`, PDL-ML-Gateway: `$body)` `$headers` `$opts)` `$payload)` `$prompt` `$url`

## .pd files read as text (3)

`PDL::PP` could not process them here, so functions that they define in loops may be missing.

PDL-DSP-Iir `iir.pd`, PDL-Fit-Levmar `levmar.pd`, PDL-Fit-OO `lib/PDL/Fit/Householder.pd`

## No issue-notify.yml (49)

No `.github/workflows/issue-notify.yml`.

Alien-Arrow, Alien-DuckDB, Alien-FAISS, Alien-libggml, Alien-libonnxruntime, Alien-LibTorch, Alien-LiteRT, Alien-MLPack, Alien-SentencePiece, Alien-TensorRT, Alien-TensorRT-EdgeLLM, Alien-XGBoost, PDL-DSP-Iir, PDL-Fit-OO, PDL-IO-Arrow, PDL-IO-DuckDB, PDL-IO-GGUF, PDL-IO-ONNX, PDL-IO-Protobuf, PDL-IO-Safetensors, PDL-ML, PDL-ML-A2A, PDL-ML-Agent, PDL-ML-Dataset, PDL-ML-Engine-LibTorch, PDL-ML-Engine-LiteRT, PDL-ML-Engine-MLPack, PDL-ML-Engine-ONNX, PDL-ML-Engine-TensorRT, PDL-ML-Engine-TensorRT-EdgeLLM, PDL-ML-Engine-XGBoost, PDL-ML-Gateway, PDL-ML-Hub, PDL-ML-MCP, PDL-ML-Metrics, PDL-ML-NDArray, PDL-ML-Preprocess, PDL-ML-Quantize, PDL-ML-RAG, PDL-ML-Serve, PDL-ML-Token-SentencePiece, PDL-ML-Token-Tokenisers, PDL-ML-Transformers, PDL-ML-Vector-FAISS, PDL-ML-Vision, PDL-Parallel-MPI, PDL-SampleData, PDL-StatPhys-Cluster, PDLx-FFI

## Not in devops data/project.yml (56)

No entry with a PDLPorters URL.

Alien-Arrow, Alien-DuckDB, Alien-FAISS, Alien-libggml, Alien-libonnxruntime, Alien-LibTorch, Alien-LiteRT, Alien-MLPack, Alien-SentencePiece, Alien-TensorRT, Alien-TensorRT-EdgeLLM, Alien-XGBoost, App-Prima-REPL, PDL-DSP-Fir, PDL-DSP-Iir, PDL-DSP-Windows, PDL-Fit-Levmar, PDL-IO-Arrow, PDL-IO-Browser, PDL-IO-Dicom, PDL-IO-DuckDB, PDL-IO-GGUF, PDL-IO-Matlab, PDL-IO-ONNX, PDL-IO-Protobuf, PDL-IO-Safetensors, PDL-ML, PDL-ML-A2A, PDL-ML-Agent, PDL-ML-Dataset, PDL-ML-Engine-LibTorch, PDL-ML-Engine-LiteRT, PDL-ML-Engine-MLPack, PDL-ML-Engine-ONNX, PDL-ML-Engine-TensorRT, PDL-ML-Engine-TensorRT-EdgeLLM, PDL-ML-Engine-XGBoost, PDL-ML-Gateway, PDL-ML-Hub, PDL-ML-MCP, PDL-ML-Metrics, PDL-ML-NDArray, PDL-ML-Preprocess, PDL-ML-Quantize, PDL-ML-RAG, PDL-ML-Serve, PDL-ML-Token-SentencePiece, PDL-ML-Token-Tokenisers, PDL-ML-Transformers, PDL-ML-Vector-FAISS, PDL-ML-Vision, PDL-NDBin, PDL-Parallel-MPI, PDL-Perldl2, PDL-StatPhys-Cluster, PDLx-FFI

## Commits after the latest tag

Counted 2026-12-26 on the default branch of all 98 active repositories, those without functions included. The latest tag is the nearest one in the history of the branch (`git describe --tags --abbrev=0`). Merge commits count. Each count links to the comparison on GitHub. The last column has the newest 5 commits; `results/commits_after_tag.json` has them all. Tags were not compared with the releases on CPAN.

| Repository | Latest tag | Tag date | Commits after it | Newest commits |
|---|---|---|---:|---|
| [pdl](https://github.com/PDLPorters/pdl) | 2.106 | 2026-08-18 | [179](https://github.com/PDLPorters/pdl/compare/2.106...HEAD) | credit @goosh-gh for #580<br>PDL::Doc don't split =head2 at commas inside an argument list<br>fftn proper workspace calculation - #577<br>fftn guard setting \`perms\[0\]\` for where >1 unpaired prime - #577<br>fftn add simple 10k elts \`realfft\` test like PDL::DSP::Windows - #577<br>and 174 more |
| [PDL-Parallel-MPI](https://github.com/PDLPorters/PDL-Parallel-MPI) | 0.02 | 2014-10-24 | [59](https://github.com/PDLPorters/PDL-Parallel-MPI/compare/0.02...HEAD) | simplify MPI\_Init to MPI-4 standards of ignoring ARGV<br>fix non-my in tests<br>zap VERSION etc override<br>fix some missing \`my\`<br>add in\_mpi, document mpirun better<br>and 54 more |
| [pdl-book](https://github.com/PDLPorters/pdl-book) | PDL\_Book\_20120205\_release | 2012-02-05 | [49](https://github.com/PDLPorters/pdl-book/compare/PDL_Book_20120205_release...HEAD) | Minor Corrections (#5)<br>Gassian -> Gaussian<br>normal quoting not \`'<br>thread -> broadcast<br>threadloop -> broadcastloop<br>and 44 more |
| [Alien-XGBoost](https://github.com/PDLPorters/Alien-XGBoost) | v0.05 | 2017-09-10 | [14](https://github.com/PDLPorters/Alien-XGBoost/compare/v0.05...HEAD) | Merge pull request #8 from LLC-Technologies-Collier/release/v0.051<br>release: v0.051<br>fix(windows): clone dmlc/xgboost v2.1.4 recursively with core.symlinks=false<br>docs(Changes): add unreleased {{$NEXT}} entries<br>fix(alienfile): cap CMake --parallel jobs (ALIEN\_BUILD\_JOBS / AUTOMATED\_TESTING)<br>and 9 more |
| [Alien-FFTW3](https://github.com/PDLPorters/Alien-FFTW3) | 0.04 | 2021-04-18 | [13](https://github.com/PDLPorters/Alien-FFTW3/compare/0.04...HEAD) | CI no need notify<br>Merge pull request #10 from PDLPorters/devops-46-ci-macos-latest<br>GHA: Update CI to use \`os: macos-latest\`<br>Update issue-notify from devops template<br>GHA: Install configure deps using ci-dist action<br>and 8 more |
| [extutils-f77](https://github.com/PDLPorters/extutils-f77) | 1.26 | 2021-02-16 | [13](https://github.com/PDLPorters/extutils-f77/compare/1.26...HEAD) | xt means no need guard on env var<br>CI no need notify<br>Merge pull request #16 from PDLPorters/devops-46-ci-macos-latest<br>GHA: Update CI to use \`os: macos-latest\`<br>Update issue-notify from devops template<br>and 8 more |
| [Alien-PLplot](https://github.com/PDLPorters/Alien-PLplot) | v0.001 | 2021-10-20 | [6](https://github.com/PDLPorters/Alien-PLplot/compare/v0.001...HEAD) | download-artifact -> v4<br>use macos-latest in CI<br>CI: dump build log and fail<br>Update issue-notify from devops template<br>Update from macos-latest (macos-10) to macos-11<br>and 1 more |
| [Alien-Proj4](https://github.com/PDLPorters/Alien-Proj4) | 2.019113 | 2021-11-10 | [5](https://github.com/PDLPorters/Alien-Proj4/compare/2.019113...HEAD) | Merge pull request #17 from PDLPorters/devops-46-ci-macos-latest<br>GHA: Update CI to use \`os: macos-latest\`<br>CI: dump build log and fail<br>Update issue-notify from devops template<br>GHA: Install configure deps using ci-dist action |
| [PDL-IO-Matlab](https://github.com/PDLPorters/PDL-IO-Matlab) | 0.008 | 2026-08-31 | [4](https://github.com/PDLPorters/PDL-IO-Matlab/compare/0.008...HEAD) | don't link with -lmatio when using the bundled matio<br>now under PDLPorters<br>zap now-unnecessary \`$PDL::onlinedoc\` stuff<br>Update repository and bugtracker URLs in Makefile.PL |
| [Alien-HDF4](https://github.com/PDLPorters/Alien-HDF4) | 0.06 | 2023-01-27 | [3](https://github.com/PDLPorters/Alien-HDF4/compare/0.06...HEAD) | CI no need notify<br>Merge pull request #7 from PDLPorters/devops-46-ci-macos-latest<br>GHA: Update CI to use \`os: macos-latest\` |
| [PDL-DSP-Fir](https://github.com/PDLPorters/PDL-DSP-Fir) | 0.008 | 2026-08-19 | [3](https://github.com/PDLPorters/PDL-DSP-Fir/compare/0.008...HEAD) | now under PDLPorters; update "notify" CI<br>zap now-unnecessary \`$PDL::onlinedoc\` stuff<br>Update repository and bugtracker URLs in Makefile.PL |
| [pdl-graphics-plplot](https://github.com/PDLPorters/pdl-graphics-plplot) | 0.842 | 2026-04-19 | [3](https://github.com/PDLPorters/pdl-graphics-plplot/compare/0.842...HEAD) | use loop more, and PDL\_IF\_BAD<br>adjust GenericTypes and Pars to reduce type-spec in Pars<br>add GenericTypes to all remaining pp\_def |
| [PDL-Graphics-Prima](https://github.com/PDLPorters/PDL-Graphics-Prima) | 0.21 | 2024-04-22 | [3](https://github.com/PDLPorters/PDL-Graphics-Prima/compare/0.21...HEAD) | Documentation: Add some links<br>update CI<br>CI no need notify |
| [PDL-IO-Browser](https://github.com/PDLPorters/PDL-IO-Browser) | 0.001 | 2024-11-26 | [3](https://github.com/PDLPorters/PDL-IO-Browser/compare/0.001...HEAD) | Merge pull request #1 from vaerksted/master<br>remove duplicate line<br>more inclusive issue-notify |
| [PDL-Stats](https://github.com/PDLPorters/PDL-Stats) | 0.856 | 2026-03-22 | [3](https://github.com/PDLPorters/PDL-Stats/compare/0.856...HEAD) | update "notify" CI, no need Fortran stuff<br>credit @duffee in Changes for #35 #36<br>Fix acf and acvf default handling (#36) |
| [PDL-DSP-Windows](https://github.com/PDLPorters/PDL-DSP-Windows) | release/0.103 | 2026-05-22 | [2](https://github.com/PDLPorters/PDL-DSP-Windows/compare/release/0.103...HEAD) | zap now-unnecessary \`$PDL::onlinedoc\` stuff<br>Bump version |
| [PDL-Graphics-IIS](https://github.com/PDLPorters/PDL-Graphics-IIS) | 0.001 | 2024-09-30 | [2](https://github.com/PDLPorters/PDL-Graphics-IIS/compare/0.001...HEAD) | no CI windows since unsupported<br>add CI and issue notifications |
| [pdl-linearalgebra](https://github.com/PDLPorters/pdl-linearalgebra) | 0.437 | 2026-08-17 | [2](https://github.com/PDLPorters/pdl-linearalgebra/compare/0.437...HEAD) | add \`dTHX\` to C-Perl interfaces<br>gitignore \`\*-pp-\*.h\` |
| [PDL-OpenCV](https://github.com/PDLPorters/PDL-OpenCV) | 0.002 | 2026-12-11 | [2](https://github.com/PDLPorters/PDL-OpenCV/compare/0.002...HEAD) | fix the demo - #10<br>fix t/videocapture.t to not ask question with inconsistent answers - #10 |
| [PDL-StatPhys-Cluster](https://github.com/PDLPorters/PDL-StatPhys-Cluster) | release/0.001 | 2012-07-24 | [2](https://github.com/PDLPorters/PDL-StatPhys-Cluster/compare/release/0.001...HEAD) | small doc corrections.<br>README.pod and small doc corrections. |
| [SciPDL](https://github.com/PDLPorters/SciPDL) | v2.104 | 2026-04-24 | [2](https://github.com/PDLPorters/SciPDL/compare/v2.104...HEAD) | Add UPGRADING.md runbook; reorganise gotchas across docs<br>Add BUILDING.md - step-by-step maintainer build guide |
| [PDL-Graphics-ColorSpace](https://github.com/PDLPorters/PDL-Graphics-ColorSpace) | 0.206 | 2025-01-19 | [1](https://github.com/PDLPorters/PDL-Graphics-ColorSpace/compare/0.206...HEAD) | add xt |
| [PDL-IO-Arrow](https://github.com/PDLPorters/PDL-IO-Arrow) | v0.018 | 2026-12-25 | [1](https://github.com/PDLPorters/PDL-IO-Arrow/compare/v0.018...HEAD) | fix(demo): fix warrow/wparquet arg order in demo |
| [PDL-IO-GD](https://github.com/PDLPorters/PDL-IO-GD) | 2.103 | 2025-01-06 | [1](https://github.com/PDLPorters/PDL-IO-GD/compare/2.103...HEAD) | add error-checking for gdImageCreate\* |
| [PDL-NDBin](https://github.com/PDLPorters/PDL-NDBin) | v0.029 | 2025-01-18 | [1](https://github.com/PDLPorters/PDL-NDBin/compare/v0.029...HEAD) | now under PDLPorters |

No commits after the latest tag (25): PDL-Complex 2.012, PDL-DSP-Iir release/0.002, pdl-fftw3 0.204, PDL-Filter 2.098, PDL-Fit 2.101, PDL-Fit-Levmar 0.0111, PDL-Graphics-Gnuplot 2.033, PDL-Graphics-Limits 0.031, PDL-Graphics-Simple 1.017, PDL-Graphics-TriD 2.103, PDL-GSL 2.104, PDL-IO-Dicom 2.099, PDL-IO-ENVI 2.099, PDL-IO-HDF 2.005, pdl-io-hdf5 0.762, PDL-IO-IDL 2.099, PDL-Minuit 0.002, PDL-NetCDF 4.26, PDL-Opt-NonLinear 0.091, PDL-Opt-Simplex 2.098, PDL-Perldl2 2.003, PDL-Slatec 2.098, PDL-Transform-Color 1.011, PDL-Transform-Proj4 2.099, perl5-PGPLOT 2.37

No tag in the repository's history (48); this does not mean that nothing was released: .github, Alien-Arrow, Alien-DuckDB, Alien-FAISS, Alien-libggml, Alien-libonnxruntime, Alien-LibTorch, Alien-LiteRT, Alien-MLPack, Alien-SentencePiece, Alien-TensorRT, Alien-TensorRT-EdgeLLM, App-Prima-REPL, devops, PDL-Fit-ExpRate, PDL-Fit-OO, PDL-IO-DuckDB, PDL-IO-GGUF, PDL-IO-ONNX, PDL-IO-Protobuf, PDL-IO-Safetensors, PDL-ML, PDL-ML-A2A, PDL-ML-Agent, PDL-ML-Dataset, PDL-ML-Engine-LibTorch, PDL-ML-Engine-LiteRT, PDL-ML-Engine-MLPack, PDL-ML-Engine-ONNX, PDL-ML-Engine-TensorRT, PDL-ML-Engine-TensorRT-EdgeLLM, PDL-ML-Engine-XGBoost, PDL-ML-Gateway, PDL-ML-Hub, PDL-ML-MCP, PDL-ML-Metrics, PDL-ML-NDArray, PDL-ML-Preprocess, PDL-ML-Quantize, PDL-ML-RAG, PDL-ML-Serve, PDL-ML-Token-SentencePiece, PDL-ML-Token-Tokenisers, PDL-ML-Transformers, PDL-ML-Vector-FAISS, PDL-ML-Vision, PDL-SampleData, PDLx-FFI

## All repositories

| Repository | Commit | Date | Hook | pdldoc | pdldoc-noref | pod | code |
|---|---|---|---|---:|---:|---:|---:|
| Alien-Arrow | 852657d | 2026-12-24 | - | 0 | 0 | 0 | 1 |
| Alien-DuckDB | 910439c | 2026-12-24 | - | 0 | 5 | 0 | 0 |
| Alien-FAISS | 575002f | 2026-12-23 | - | 0 | 0 | 0 | 1 |
| Alien-FFTW3 | df1a6bf | 2024-09-30 | - | 3 | 0 | 0 | 1 |
| Alien-HDF4 | f4033ad | 2024-09-30 | - | 0 | 0 | 0 | 0 |
| Alien-libggml | 2cf8c7e | 2026-12-24 | - | 0 | 0 | 0 | 1 |
| Alien-libonnxruntime | 93eba66 | 2026-12-25 | - | 0 | 0 | 0 | 1 |
| Alien-LibTorch | 81467c7 | 2026-12-24 | - | 0 | 0 | 0 | 1 |
| Alien-LiteRT | ef7b636 | 2026-12-24 | - | 0 | 0 | 0 | 1 |
| Alien-MLPack | d91f29c | 2026-12-24 | - | 0 | 0 | 0 | 1 |
| Alien-PLplot | d34f768 | 2024-09-05 | - | 0 | 0 | 0 | 1 |
| Alien-Proj4 | d32a1a7 | 2024-04-08 | - | 0 | 0 | 0 | 7 |
| Alien-SentencePiece | c2cb85f | 2026-12-23 | - | 0 | 0 | 0 | 1 |
| Alien-TensorRT | bddbec0 | 2026-12-24 | - | 0 | 0 | 0 | 1 |
| Alien-TensorRT-EdgeLLM | e711b43 | 2026-12-24 | - | 0 | 0 | 0 | 1 |
| Alien-XGBoost | 0d0ecc3 | 2026-12-23 | - | 0 | 0 | 0 | 2 |
| App-Prima-REPL | 4240c21 | 2024-09-30 | - | 0 | 0 | 11 | 59 |
| extutils-f77 | c07d13c | 2025-06-02 | - | 0 | 6 | 0 | 10 |
| pdl | 59e9787 | 2026-12-26 | pdlpp_postamble | 658 | 71 | 23 | 293 |
| PDL-Complex | 4f276ed | 2026-08-19 | pdlpp_postamble | 41 | 2 | 1 | 10 |
| PDL-DSP-Fir | 5dc3509 | 2026-12-23 | pdldoc_add | 4 | 4 | 0 | 1 |
| PDL-DSP-Iir | 229efff | 2012-07-29 | pdlpp_postamble | 3 | 0 | 0 | 1 |
| PDL-DSP-Windows | 15f2507 | 2026-12-23 | - | 15 | 0 | 43 | 43 |
| pdl-fftw3 | eda2ba3 | 2026-08-17 | pdlpp_postamble | 55 | 0 | 0 | 11 |
| PDL-Filter | 72e87b8 | 2026-08-19 | pdldoc_add | 0 | 0 | 0 | 5 |
| PDL-Fit | 31df37a | 2026-08-17 | pdlpp_postamble+pdldoc_add | 6 | 0 | 0 | 0 |
| PDL-Fit-ExpRate | 48c2965 | 2024-04-08 | - | 0 | 0 | 0 | 0 |
| PDL-Fit-Levmar | af2cd30 | 2026-08-31 | pdlpp_postamble | 9 | 0 | 0 | 34 |
| PDL-Fit-OO | a18a3b1 | 2015-06-18 | - | 1 | 4 | 5 | 7 |
| PDL-Graphics-ColorSpace | 25c2a3e | 2025-01-19 | pdlpp_postamble | 19 | 1 | 0 | 2 |
| PDL-Graphics-Gnuplot | cee6fe1 | 2026-08-17 | pdldoc_add | 29 | 0 | 0 | 11 |
| PDL-Graphics-IIS | c8df7a2 | 2024-09-30 | pdlpp_postamble | 5 | 0 | 0 | 3 |
| PDL-Graphics-Limits | 7578018 | 2026-08-17 | pdldoc_add | 1 | 0 | 0 | 20 |
| pdl-graphics-plplot | c87404b | 2026-04-19 | pdlpp_postamble | 169 | 1 | 0 | 32 |
| PDL-Graphics-Prima | f5f5f57 | 2025-01-30 | - | 0 | 13 | 61 | 124 |
| PDL-Graphics-Simple | 459f67a | 2026-08-17 | pdldoc_add | 15 | 0 | 0 | 12 |
| PDL-Graphics-TriD | 7f2f214 | 2026-12-24 | pdlpp_postamble+pdldoc_add | 37 | 2 | 4 | 231 |
| PDL-GSL | f20261d | 2026-12-13 | pdlpp_postamble | 410 | 0 | 1 | 12 |
| PDL-IO-Arrow | cfd50f7 | 2026-12-25 | - | 7 | 0 | 0 | 9 |
| PDL-IO-Browser | 0e60cce | 2026-11-12 | pdlpp_postamble | 1 | 0 | 0 | 0 |
| PDL-IO-Dicom | e4c69f4 | 2026-08-17 | pdldoc_add | 1 | 0 | 0 | 2 |
| PDL-IO-DuckDB | bc8c2f4 | 2026-12-25 | - | 3 | 0 | 0 | 0 |
| PDL-IO-ENVI | b824d43 | 2026-08-17 | pdldoc_add | 2 | 0 | 0 | 0 |
| PDL-IO-GD | e6fed1e | 2026-05-23 | pdlpp_postamble | 4 | 155 | 11 | 10 |
| PDL-IO-GGUF | 8b84244 | 2026-12-24 | pdldoc_add | 0 | 0 | 0 | 3 |
| PDL-IO-HDF | 154c02b | 2026-09-05 | pdlpp_postamble+pdldoc_add | 2 | 0 | 22 | 20 |
| pdl-io-hdf5 | 097033d | 2025-05-01 | pdlpp_postamble | 51 | 0 | 0 | 4 |
| PDL-IO-IDL | b9a09a3 | 2026-08-17 | pdldoc_add | 1 | 0 | 0 | 17 |
| PDL-IO-Matlab | cc9ad05 | 2026-12-23 | pdlpp_postamble | 0 | 13 | 0 | 21 |
| PDL-IO-ONNX | e1b7596 | 2026-12-24 | pdldoc_add | 0 | 0 | 0 | 2 |
| PDL-IO-Protobuf | b511568 | 2026-12-24 | pdldoc_add | 0 | 5 | 0 | 0 |
| PDL-IO-Safetensors | befceb4 | 2026-12-23 | pdldoc_add | 0 | 3 | 0 | 0 |
| pdl-linearalgebra | 432302a | 2026-12-02 | pdlpp_postamble+pdldoc_add | 284 | 1 | 0 | 20 |
| PDL-Minuit | 57a08b8 | 2026-03-04 | pdlpp_postamble | 8 | 0 | 0 | 10 |
| PDL-ML | 9cbcf1d | 2026-12-25 | pdldoc_add | 0 | 5 | 0 | 22 |
| PDL-ML-A2A | 7bdb025 | 2026-12-25 | pdldoc_add | 0 | 0 | 0 | 18 |
| PDL-ML-Agent | d849b3c | 2026-12-24 | pdldoc_add | 0 | 0 | 0 | 14 |
| PDL-ML-Dataset | 190da02 | 2026-12-24 | pdldoc_add | 0 | 0 | 0 | 17 |
| PDL-ML-Engine-LibTorch | fca51c2 | 2026-12-24 | - | 0 | 0 | 0 | 72 |
| PDL-ML-Engine-LiteRT | 1f53b26 | 2026-12-11 | - | 0 | 0 | 0 | 13 |
| PDL-ML-Engine-MLPack | ef9edaf | 2026-12-24 | - | 3 | 0 | 0 | 7 |
| PDL-ML-Engine-ONNX | 13f99be | 2026-12-24 | - | 4 | 0 | 0 | 10 |
| PDL-ML-Engine-TensorRT | 6e30c69 | 2026-12-21 | - | 0 | 0 | 0 | 13 |
| PDL-ML-Engine-TensorRT-EdgeLLM | 8e8f874 | 2026-12-21 | - | 0 | 0 | 6 | 17 |
| PDL-ML-Engine-XGBoost | 5277c60 | 2026-12-21 | - | 4 | 0 | 0 | 10 |
| PDL-ML-Gateway | 61c0a14 | 2026-12-25 | pdldoc_add | 0 | 10 | 0 | 12 |
| PDL-ML-Hub | 9296582 | 2026-12-25 | pdldoc_add | 0 | 0 | 0 | 7 |
| PDL-ML-MCP | ffc8e82 | 2026-12-25 | pdldoc_add | 0 | 0 | 0 | 16 |
| PDL-ML-Metrics | 915f6cd | 2026-12-24 | pdldoc_add | 0 | 0 | 0 | 9 |
| PDL-ML-NDArray | f51f68a | 2026-12-26 | - | 0 | 0 | 0 | 66 |
| PDL-ML-Preprocess | e739106 | 2026-12-25 | pdldoc_add | 0 | 0 | 0 | 11 |
| PDL-ML-Quantize | 04bed5c | 2026-12-25 | pdldoc_add | 0 | 0 | 0 | 33 |
| PDL-ML-RAG | 2de0401 | 2026-12-24 | pdldoc_add | 3 | 0 | 0 | 11 |
| PDL-ML-Serve | 16f6758 | 2026-12-24 | pdldoc_add | 0 | 3 | 0 | 31 |
| PDL-ML-Token-SentencePiece | fb5a143 | 2026-12-21 | - | 0 | 0 | 0 | 5 |
| PDL-ML-Token-Tokenisers | 5a38f39 | 2026-12-24 | pdldoc_add | 0 | 0 | 0 | 6 |
| PDL-ML-Transformers | 1bc3c4b | 2026-12-24 | pdldoc_add | 0 | 0 | 0 | 13 |
| PDL-ML-Vector-FAISS | 48da4d1 | 2026-12-25 | - | 2 | 0 | 0 | 4 |
| PDL-ML-Vision | 7076771 | 2026-12-25 | pdldoc_add | 0 | 5 | 0 | 18 |
| PDL-NDBin | 78fe04f | 2026-11-23 | pdlpp_postamble | 6 | 53 | 2 | 0 |
| PDL-NetCDF | 721618e | 2026-11-19 | pdlpp_postamble | 22 | 0 | 0 | 0 |
| PDL-OpenCV | 630152c | 2026-12-11 | pdlpp_postamble | 269 | 10 | 0 | 3 |
| PDL-Opt-NonLinear | 66bc574 | 2026-12-23 | pdlpp_postamble | 13 | 0 | 0 | 4 |
| PDL-Opt-Simplex | fe2c8e6 | 2026-08-17 | pdldoc_add | 1 | 0 | 0 | 7 |
| PDL-Parallel-MPI | 514a499 | 2026-12-26 | - | 0 | 0 | 11 | 0 |
| PDL-Perldl2 | 85ebe6f | 2026-03-08 | - | 0 | 2 | 0 | 8 |
| PDL-SampleData | e70e017 | 2012-01-19 | - | 0 | 3 | 0 | 0 |
| PDL-Slatec | b9d25a1 | 2026-03-22 | pdlpp_postamble | 12 | 9 | 0 | 1 |
| PDL-StatPhys-Cluster | 76116ea | 2012-07-24 | pdlpp_postamble | 2 | 0 | 0 | 0 |
| PDL-Stats | 7c24c68 | 2026-12-23 | pdlpp_postamble | 64 | 11 | 0 | 5 |
| PDL-Transform-Color | df7e481 | 2026-08-17 | pdldoc_add | 16 | 1 | 0 | 9 |
| PDL-Transform-Proj4 | d1146e6 | 2026-02-26 | pdlpp_postamble | 0 | 184 | 1 | 9 |
| PDLx-FFI | 0253efc | 2022-11-03 | - | 0 | 0 | 0 | 0 |
| perl5-PGPLOT | 471b6bb | 2026-11-06 | - | 50 | 5 | 8 | 194 |
