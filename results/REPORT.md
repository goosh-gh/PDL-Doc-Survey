# Survey of the PDLPorters repositories

Made 2026-12-27 by `run_survey.sh` with PDL 2.106. It reads the default branch of each repository on GitHub, not the releases on CPAN.

- [Commits after the latest tag](#commits-after-the-latest-tag)
- [Function documentation](#function-documentation)

## Commits after the latest tag

Counted 2026-12-27 on the default branch of all 98 active repositories, those without functions included. The latest tag is the nearest one in the history of the branch (`git describe --tags --abbrev=0`). Where there is no tag, all the commits count. Tags were not compared with the releases on CPAN, so a release made without a tag is not seen here.

Commits that change only CI files (`.github/` and the like) are not counted, nor are merges (the commits they bring in are) and commits that change no file; the column "Not counted" has their number. Each count links to the commits on GitHub, where all of them are shown. The last column has the newest 5 of the counted ones; `results/commits_after_tag.json` has every commit. The repositories with the latest commits come first.

| Repository | Last commit | Latest tag | Tag date | Commits after it | Not counted | Newest commits |
|---|---|---|---|---:|---:|---|
| [pdl](https://github.com/PDLPorters/pdl) | 2026-12-27 | 2.106 | 2026-08-18 | [171](https://github.com/PDLPorters/pdl/compare/2.106...HEAD) | 12 | fix get\_dataref breakage - #581<br>tighten up t/fastraw.t<br>already checked mmap supported<br>tidy IO::FastRaw<br>credit @goosh-gh for #580<br>and 166 more |
| [PDL-Parallel-MPI](https://github.com/PDLPorters/PDL-Parallel-MPI) | 2026-12-26 | 0.02 | 2014-10-24 | [59](https://github.com/PDLPorters/PDL-Parallel-MPI/compare/0.02...HEAD) | 0 | simplify MPI\_Init to MPI-4 standards of ignoring ARGV<br>fix non-my in tests<br>zap VERSION etc override<br>fix some missing \`my\`<br>add in\_mpi, document mpirun better<br>and 54 more |
| [PDL-ML](https://github.com/PDLPorters/PDL-ML) | 2026-12-26 | none | - | [36](https://github.com/PDLPorters/PDL-ML/commits/HEAD) | 7 | feat: add Monitor, Explain, Registry, Tune, Guard, and Cloud::VertexAI<br>docs: list public functions in pdldoc<br>docs: say how to document functions for pdldoc<br>feat: enforce CLONE\_SKIP, non-square shapes, and pre-commit hygiene checks<br>docs: add CONTRIBUTING.md with ABI, dtype, and packaging best practices<br>and 31 more |
| [PDL-ML-Engine-ONNX](https://github.com/PDLPorters/PDL-ML-Engine-ONNX) | 2026-12-26 | none | - | [28](https://github.com/PDLPorters/PDL-ML-Engine-ONNX/commits/HEAD) | 12 | feat: add device\_used() to Session and ONNX wrapper<br>docs: list public functions in pdldoc<br>docs: update copyright notice to Google LLC and contributors<br>release: v0.018<br>docs(Changes): add unreleased {{$NEXT}} entries<br>and 23 more |
| [PDL-ML-Engine-LibTorch](https://github.com/PDLPorters/PDL-ML-Engine-LibTorch) | 2026-12-26 | none | - | [26](https://github.com/PDLPorters/PDL-ML-Engine-LibTorch/commits/HEAD) | 11 | feat: implement NDArray backend ops and backward closures on LibTorch<br>docs: list public functions in pdldoc<br>docs: update copyright notice to Google LLC and contributors<br>release: v0.017<br>docs(Changes): add unreleased {{$NEXT}} entries<br>and 21 more |
| [PDL-ML-Gateway](https://github.com/PDLPorters/PDL-ML-Gateway) | 2026-12-26 | none | - | [16](https://github.com/PDLPorters/PDL-ML-Gateway/commits/HEAD) | 8 | feat: add weighted canary splitting and async shadow mirroring<br>docs: list public functions in pdldoc<br>feat: add virtual models with automatic routing<br>fix(security): enable TLS verify\_SSL in Client<br>release: v0.016<br>and 11 more |
| [PDL-ML-NDArray](https://github.com/PDLPorters/PDL-ML-NDArray) | 2026-12-26 | none | - | [15](https://github.com/PDLPorters/PDL-ML-NDArray/commits/HEAD) | 0 | ci: fix Debian check and limit IRC to PDLPorters<br>fix(dlpack): guard owner\_sv and non-CPU pointers<br>release: v0.002<br>docs(Changes): add unreleased {{$NEXT}} entries<br>chore: apply PDLPorters review hygiene (tests, pdldoc\_add, ndarray wording, CI)<br>and 10 more |
| [PDL-IO-ONNX](https://github.com/PDLPorters/PDL-IO-ONNX) | 2026-12-26 | none | - | [13](https://github.com/PDLPorters/PDL-IO-ONNX/commits/HEAD) | 6 | feat: emit opset, graph IO, and attrs in wonnx<br>docs: update copyright notice to Google LLC and contributors<br>release: v0.016<br>docs(Changes): add unreleased {{$NEXT}} entries<br>chore: apply PDLPorters review hygiene (tests, pdldoc\_add, ndarray wording, CI)<br>and 8 more |
| [PDL-ML-Dataset](https://github.com/PDLPorters/PDL-ML-Dataset) | 2026-12-26 | none | - | [7](https://github.com/PDLPorters/PDL-ML-Dataset/commits/HEAD) | 2 | feat: add stratified, time-series, group splits and class\_weights<br>docs: list public functions in pdldoc<br>release: v0.002<br>docs(Changes): add unreleased {{$NEXT}} entries<br>chore: apply PDLPorters review hygiene (tests, pdldoc\_add, ndarray wording, CI)<br>and 2 more |
| [PDL-IO-DuckDB](https://github.com/PDLPorters/PDL-IO-DuckDB) | 2026-12-25 | none | - | [25](https://github.com/PDLPorters/PDL-IO-DuckDB/commits/HEAD) | 13 | fix(xs): guard non-VARCHAR DuckDB column types<br>release: v0.018<br>docs: update copyright notice to Google LLC and contributors<br>ci: add Perl::Critic, LICENSE, and C/XS static analysis + ASan/UBSan checks<br>release: v0.017<br>and 20 more |
| [PDL-ML-Vector-FAISS](https://github.com/PDLPorters/PDL-ML-Vector-FAISS) | 2026-12-25 | none | - | [24](https://github.com/PDLPorters/PDL-ML-Vector-FAISS/commits/HEAD) | 13 | fix(demo): use flat\_l2() in FAISS demo<br>release: v0.017<br>docs: update copyright notice to Google LLC and contributors<br>ci: add Perl::Critic, LICENSE, and C/XS static analysis + ASan/UBSan checks<br>docs(Changes): add unreleased {{$NEXT}} entries<br>and 19 more |
| [Alien-libonnxruntime](https://github.com/PDLPorters/Alien-libonnxruntime) | 2026-12-25 | none | - | [20](https://github.com/PDLPorters/Alien-libonnxruntime/commits/HEAD) | 3 | fix(security): enable verify\_SSL in alienfile<br>docs(Changes): add unreleased {{}} entries<br>chore: declare Path::Tiny and HTTP::Tiny in CONFIGURE/BUILD\_REQUIRES<br>docs: update copyright notice to Google LLC and contributors<br>release: v0.016<br>and 15 more |
| [PDL-ML-Quantize](https://github.com/PDLPorters/PDL-ML-Quantize) | 2026-12-25 | none | - | [20](https://github.com/PDLPorters/PDL-ML-Quantize/commits/HEAD) | 6 | fix(fp8): encode NaN/Inf as 0x7F/0xFF<br>release: v0.016<br>docs: update copyright notice to Google LLC and contributors<br>docs(Changes): add unreleased {{$NEXT}} entries<br>fix(fp8): handle NaN/Inf and decode 0x7F/0xFF as NaN in e4m3fn helpers<br>and 15 more |
| [PDL-ML-Preprocess](https://github.com/PDLPorters/PDL-ML-Preprocess) | 2026-12-25 | none | - | [19](https://github.com/PDLPorters/PDL-ML-Preprocess/commits/HEAD) | 3 | fix(demo): use real Preprocess functions in demo<br>docs(Changes): add unreleased {{}} entries<br>feat: add PDL::Transform factories (t\_standardize, t\_minmax, t\_l2norm, t\_onehot)<br>docs: update copyright notice to Google LLC and contributors<br>release: v0.016<br>and 14 more |
| [PDL-ML-Hub](https://github.com/PDLPorters/PDL-ML-Hub) | 2026-12-25 | none | - | [13](https://github.com/PDLPorters/PDL-ML-Hub/commits/HEAD) | 7 | fix(security): enable TLS verify\_SSL in Hub<br>docs: update copyright notice to Google LLC and contributors<br>release: v0.015<br>docs(Changes): add unreleased {{$NEXT}} entries<br>build: defer PDL::Core::Dev require to postamble for clean cpanm --installdeps<br>and 8 more |
| [PDL-ML-MCP](https://github.com/PDLPorters/PDL-ML-MCP) | 2026-12-25 | none | - | [12](https://github.com/PDLPorters/PDL-ML-MCP/commits/HEAD) | 0 | fix(security): enable TLS verify\_SSL in Client<br>ci: add Perl::Critic, LICENSE, and C/XS static analysis + ASan/UBSan checks<br>release: v0.002<br>docs(Changes): add unreleased {{$NEXT}} entries<br>chore: apply PDLPorters review hygiene (tests, pdldoc\_add, ndarray wording, CI)<br>and 7 more |
| [PDL-ML-Vision](https://github.com/PDLPorters/PDL-ML-Vision) | 2026-12-25 | none | - | [9](https://github.com/PDLPorters/PDL-ML-Vision/commits/HEAD) | 0 | docs(synopsis): fix runnable Vision SYNOPSIS<br>docs(Changes): add unreleased {{}} entries<br>feat: add imread/imwrite (PNM, PDL::IO::Pic, OpenCV) and wire PDL::Transform::OpenCV<br>release: v0.002<br>docs(Changes): add unreleased {{$NEXT}} entries<br>and 4 more |
| [PDL-ML-A2A](https://github.com/PDLPorters/PDL-ML-A2A) | 2026-12-25 | none | - | [7](https://github.com/PDLPorters/PDL-ML-A2A/commits/HEAD) | 0 | fix(security): enable TLS verify\_SSL in Client<br>ci: add Perl::Critic, LICENSE, and C/XS static analysis + ASan/UBSan checks<br>release: v0.002<br>docs(Changes): add unreleased {{$NEXT}} entries<br>chore: apply PDLPorters review hygiene (tests, pdldoc\_add, ndarray wording, CI)<br>and 2 more |
| [PDL-IO-Arrow](https://github.com/PDLPorters/PDL-IO-Arrow) | 2026-12-25 | v0.018 | 2026-12-25 | [1](https://github.com/PDLPorters/PDL-IO-Arrow/compare/v0.018...HEAD) | 0 | fix(demo): fix warrow/wparquet arg order in demo |
| [PDL-ML-Engine-MLPack](https://github.com/PDLPorters/PDL-ML-Engine-MLPack) | 2026-12-24 | none | - | [26](https://github.com/PDLPorters/PDL-ML-Engine-MLPack/commits/HEAD) | 12 | release: v0.018<br>docs(Changes): add unreleased {{$NEXT}} entries<br>docs/build(win32): add MSWin32 build support, README instructions, and CI workflow<br>Fix MSWin32 ensmallen discovery, MSYS2 mlpack.pc path, and OpenBLAS link<br>chore: apply PDLPorters review hygiene (tests, pdldoc\_add, ndarray wording, CI)<br>and 21 more |
| [PDL-IO-Safetensors](https://github.com/PDLPorters/PDL-IO-Safetensors) | 2026-12-24 | none | - | [20](https://github.com/PDLPorters/PDL-IO-Safetensors/commits/HEAD) | 4 | docs(Changes): add unreleased {{$NEXT}} entries<br>release: v0.018<br>chore: apply PDLPorters review hygiene (tests, pdldoc\_add, ndarray wording, CI)<br>chore: bump version to 0.017 and update Changes<br>chore: add missing files to MANIFEST<br>and 15 more |
| [Alien-LibTorch](https://github.com/PDLPorters/Alien-LibTorch) | 2026-12-24 | none | - | [19](https://github.com/PDLPorters/Alien-LibTorch/commits/HEAD) | 3 | release: v0.005<br>docs(Changes): add unreleased {{$NEXT}} entries<br>docs/build(win32): add MSWin32 build support, README instructions, and CI workflow<br>Fix MSWin32 nvidia-smi stderr redirect and CUDA UMD Version parsing<br>chore: apply PDLPorters review hygiene (tests, pdldoc\_add, ndarray wording, CI)<br>and 14 more |
| [Alien-LiteRT](https://github.com/PDLPorters/Alien-LiteRT) | 2026-12-24 | none | - | [16](https://github.com/PDLPorters/Alien-LiteRT/commits/HEAD) | 4 | release: v0.015<br>docs: update copyright notice to Google LLC and contributors<br>fix(alienfile): use no\_chdir => 1 in File::Find staging callbacks<br>fix(windows): build static libs (-DBUILD\_SHARED\_LIBS=OFF) on MSWin32 to avoid abseil Win32Waiter DLL-export error<br>fix(windows): strip MSVC /flag args from gemmlowp flags.make for MinGW GCC<br>and 11 more |
| [PDL-ML-RAG](https://github.com/PDLPorters/PDL-ML-RAG) | 2026-12-24 | none | - | [16](https://github.com/PDLPorters/PDL-ML-RAG/commits/HEAD) | 3 | release: v0.017<br>docs(Changes): add unreleased {{$NEXT}} entries<br>ci: fix workflow configure deps, optional xt guard, and fork irc-notify<br>chore: apply PDLPorters review hygiene (tests, pdldoc\_add, xt FAISS)<br>chore: sync PR #95 release updates from google-auth-library-perl<br>and 11 more |
| [Alien-FAISS](https://github.com/PDLPorters/Alien-FAISS) | 2026-12-24 | none | - | [15](https://github.com/PDLPorters/Alien-FAISS/commits/HEAD) | 7 | docs(Changes): add unreleased {{$NEXT}} entries<br>release: v0.016<br>chore: apply PDLPorters review hygiene (tests, pdldoc\_add, ndarray wording, CI)<br>chore: bump version to 0.015 and update Changes<br>chore: stop tracking build artifacts in git<br>and 10 more |
| [Alien-Arrow](https://github.com/PDLPorters/Alien-Arrow) | 2026-12-24 | none | - | [14](https://github.com/PDLPorters/Alien-Arrow/commits/HEAD) | 8 | release: v0.016<br>fix(win32): use meta->after\_hook(gather\_system) so cflags/libs are populated on MSWin32<br>docs: update copyright notice to Google LLC and contributors<br>release: v0.015<br>docs(Changes): add unreleased {{$NEXT}} entries<br>and 9 more |
| [Alien-DuckDB](https://github.com/PDLPorters/Alien-DuckDB) | 2026-12-24 | none | - | [14](https://github.com/PDLPorters/Alien-DuckDB/commits/HEAD) | 6 | docs: update copyright notice to Google LLC and contributors<br>release: v0.044<br>docs(Changes): add unreleased {{$NEXT}} entries and fix 0.03\_01 date<br>chore: apply PDLPorters review hygiene (tests, pdldoc\_add, ndarray wording, CI)<br>chore: bump version and Changes for release (sync galp 3b6402f5)<br>and 9 more |
| [PDL-IO-GGUF](https://github.com/PDLPorters/PDL-IO-GGUF) | 2026-12-24 | none | - | [14](https://github.com/PDLPorters/PDL-IO-GGUF/commits/HEAD) | 3 | release: v0.016<br>docs(Changes): add unreleased {{$NEXT}} entries<br>chore: apply PDLPorters review hygiene (tests, pdldoc\_add, ndarray wording, CI)<br>chore: bump version and Changes for release (sync galp 3b6402f5)<br>fix: address PR #66 review feedback and trim doc filler<br>and 9 more |
| [PDL-IO-Protobuf](https://github.com/PDLPorters/PDL-IO-Protobuf) | 2026-12-24 | none | - | [14](https://github.com/PDLPorters/PDL-IO-Protobuf/commits/HEAD) | 8 | release: v0.016<br>docs(Changes): add unreleased {{$NEXT}} entries<br>chore: apply PDLPorters review hygiene (tests, pdldoc\_add, ndarray wording, CI)<br>chore: bump version and Changes for release (sync galp 3b6402f5)<br>sync: ingest galp PR #69 review &amp; audit fixes (37f85c13)<br>and 9 more |
| [PDL-ML-Metrics](https://github.com/PDLPorters/PDL-ML-Metrics) | 2026-12-24 | none | - | [14](https://github.com/PDLPorters/PDL-ML-Metrics/commits/HEAD) | 3 | release: v0.016<br>docs(Changes): add unreleased {{$NEXT}} entries<br>chore: apply PDLPorters review hygiene (tests, pdldoc\_add, ndarray wording, CI)<br>chore: bump version and Changes for release (sync galp 3b6402f5)<br>fix: address PR #66 review feedback and trim doc filler<br>and 9 more |
| [Alien-libggml](https://github.com/PDLPorters/Alien-libggml) | 2026-12-24 | none | - | [13](https://github.com/PDLPorters/Alien-libggml/commits/HEAD) | 5 | release: v0.005<br>docs(Changes): add unreleased {{$NEXT}} entries<br>chore: apply PDLPorters review hygiene (tests, pdldoc\_add, ndarray wording, CI)<br>chore: bump version and Changes for release (sync galp 3b6402f5)<br>sync: ingest galp PR #71 cross-distro fixes (7a0f89b3)<br>and 8 more |
| [PDL-ML-Serve](https://github.com/PDLPorters/PDL-ML-Serve) | 2026-12-24 | none | - | [13](https://github.com/PDLPorters/PDL-ML-Serve/commits/HEAD) | 6 | release: v0.017<br>feat(Serve): add Schema, LogitProcessor, admit(), cancel(), SSE, and LRU prefix cache<br>docs: update copyright notice to Google LLC and contributors<br>release: v0.016<br>docs(Changes): add unreleased {{$NEXT}} entries<br>and 8 more |
| [Alien-MLPack](https://github.com/PDLPorters/Alien-MLPack) | 2026-12-24 | none | - | [12](https://github.com/PDLPorters/Alien-MLPack/commits/HEAD) | 6 | docs: update copyright notice to Google LLC and contributors<br>release: v0.015<br>docs(Changes): add unreleased {{$NEXT}} entries<br>chore: apply PDLPorters review hygiene (tests, pdldoc\_add, ndarray wording, CI)<br>chore: bump version and Changes for release (sync galp 3b6402f5)<br>and 7 more |
| [Alien-SentencePiece](https://github.com/PDLPorters/Alien-SentencePiece) | 2026-12-24 | none | - | [12](https://github.com/PDLPorters/Alien-SentencePiece/commits/HEAD) | 7 | release: v0.015<br>docs(Changes): add unreleased {{$NEXT}} entries<br>chore: apply PDLPorters review hygiene (tests, pdldoc\_add, ndarray wording, CI)<br>chore: bump version and Changes for release (sync galp 3b6402f5)<br>sync: ingest galp PR #69 review &amp; audit fixes (37f85c13)<br>and 7 more |
| [Alien-TensorRT-EdgeLLM](https://github.com/PDLPorters/Alien-TensorRT-EdgeLLM) | 2026-12-24 | none | - | [10](https://github.com/PDLPorters/Alien-TensorRT-EdgeLLM/commits/HEAD) | 1 | release: v0.015<br>docs(Changes): add unreleased {{$NEXT}} entries<br>fix(alienfile): cap CMake --parallel jobs (ALIEN\_BUILD\_JOBS / AUTOMATED\_TESTING)<br>feat(alienfile): add GitHub share fetch and CMake build for TensorRT-Edge-LLM<br>chore: apply PDLPorters review hygiene (tests, pdldoc\_add, ndarray wording, CI)<br>and 5 more |
| [PDL-ML-Token-Tokenisers](https://github.com/PDLPorters/PDL-ML-Token-Tokenisers) | 2026-12-24 | none | - | [10](https://github.com/PDLPorters/PDL-ML-Token-Tokenisers/commits/HEAD) | 2 | release: v0.015<br>docs(Changes): add unreleased {{$NEXT}} entries<br>chore: apply PDLPorters review hygiene (tests, pdldoc\_add, ndarray wording, CI)<br>Sync Wave 1 RFC v6 updates from galp/PDL<br>chore: sync updates and bump version to 0.013 from google-auth-library-perl<br>and 5 more |
| [Alien-TensorRT](https://github.com/PDLPorters/Alien-TensorRT) | 2026-12-24 | none | - | [9](https://github.com/PDLPorters/Alien-TensorRT/commits/HEAD) | 4 | release: v0.013<br>docs(Changes): add unreleased {{$NEXT}} entries<br>feat(alienfile): add share download/extract hook for NVIDIA TensorRT archives<br>docs/build(win32): add MSWin32 build support, README instructions, and CI workflow<br>chore: apply PDLPorters review hygiene (tests, pdldoc\_add, ndarray wording, CI)<br>and 4 more |
| [Alien-XGBoost](https://github.com/PDLPorters/Alien-XGBoost) | 2026-12-24 | v0.05 | 2017-09-10 | [8](https://github.com/PDLPorters/Alien-XGBoost/compare/v0.05...HEAD) | 6 | release: v0.051<br>fix(windows): clone dmlc/xgboost v2.1.4 recursively with core.symlinks=false<br>docs(Changes): add unreleased {{$NEXT}} entries<br>fix(alienfile): cap CMake --parallel jobs (ALIEN\_BUILD\_JOBS / AUTOMATED\_TESTING)<br>fix(alienfile): use GitHub archive tag URL for xgboost v2.1.4<br>and 3 more |
| [PDL-ML-Agent](https://github.com/PDLPorters/PDL-ML-Agent) | 2026-12-24 | none | - | [7](https://github.com/PDLPorters/PDL-ML-Agent/commits/HEAD) | 0 | release: v0.002<br>docs(Changes): add unreleased {{$NEXT}} entries<br>chore: apply PDLPorters review hygiene (tests, pdldoc\_add, ndarray wording, CI)<br>chore: bump version to 0.002 and update Changes<br>fix(windows): portable path separators, symlink skip, and stdio child script<br>and 2 more |
| [PDL-ML-Transformers](https://github.com/PDLPorters/PDL-ML-Transformers) | 2026-12-24 | none | - | [5](https://github.com/PDLPorters/PDL-ML-Transformers/commits/HEAD) | 0 | release: v0.002<br>docs(Changes): add unreleased {{$NEXT}} entries<br>chore: apply PDLPorters review hygiene (tests, pdldoc\_add, ndarray wording, CI)<br>Initial PDL-ML-Transformers 0.001 release from google-auth-library-perl<br>Initial commit |
| [PDL-IO-Matlab](https://github.com/PDLPorters/PDL-IO-Matlab) | 2026-12-23 | 0.008 | 2026-08-31 | [3](https://github.com/PDLPorters/PDL-IO-Matlab/compare/0.008...HEAD) | 1 | don't link with -lmatio when using the bundled matio<br>zap now-unnecessary \`$PDL::onlinedoc\` stuff<br>Update repository and bugtracker URLs in Makefile.PL |
| [PDL-DSP-Fir](https://github.com/PDLPorters/PDL-DSP-Fir) | 2026-12-23 | 0.008 | 2026-08-19 | [2](https://github.com/PDLPorters/PDL-DSP-Fir/compare/0.008...HEAD) | 1 | zap now-unnecessary \`$PDL::onlinedoc\` stuff<br>Update repository and bugtracker URLs in Makefile.PL |
| [PDL-DSP-Windows](https://github.com/PDLPorters/PDL-DSP-Windows) | 2026-12-23 | release/0.103 | 2026-05-22 | [2](https://github.com/PDLPorters/PDL-DSP-Windows/compare/release/0.103...HEAD) | 0 | zap now-unnecessary \`$PDL::onlinedoc\` stuff<br>Bump version |
| [PDL-ML-Engine-XGBoost](https://github.com/PDLPorters/PDL-ML-Engine-XGBoost) | 2026-12-21 | none | - | [19](https://github.com/PDLPorters/PDL-ML-Engine-XGBoost/commits/HEAD) | 6 | chore: bump version to 0.018 and update Changes<br>fix: use XGBoosterPredictFromDMatrix for XGBoost 3.5+ compatibility<br>chore: add missing files to MANIFEST<br>build: remove PDL\_USE\_SYSTEM\_LIBS override from Makefile.PL<br>chore: bump version and Changes for release (sync galp 3b6402f5)<br>and 14 more |
| [PDL-ML-Token-SentencePiece](https://github.com/PDLPorters/PDL-ML-Token-SentencePiece) | 2026-12-21 | none | - | [18](https://github.com/PDLPorters/PDL-ML-Token-SentencePiece/commits/HEAD) | 6 | chore: bump version to 0.017 and update Changes<br>build: remove PDL\_USE\_SYSTEM\_LIBS override from Makefile.PL<br>chore: bump version and Changes for release (sync galp 3b6402f5)<br>sync: ingest galp PR #69 review &amp; audit fixes (37f85c13)<br>fix: address PR #66 review feedback and trim doc filler<br>and 13 more |
| [PDL-ML-Engine-TensorRT](https://github.com/PDLPorters/PDL-ML-Engine-TensorRT) | 2026-12-21 | none | - | [12](https://github.com/PDLPorters/PDL-ML-Engine-TensorRT/commits/HEAD) | 1 | chore: bump version to 0.016 and update Changes<br>chore: add missing files to MANIFEST<br>feat: add run\_dlpack() to PDL::ML::Engine::TensorRT<br>chore: bump version and Changes for release (sync galp 3b6402f5)<br>sync: ingest galp PR #69 review &amp; audit fixes (37f85c13)<br>and 7 more |
| [PDL-ML-Engine-TensorRT-EdgeLLM](https://github.com/PDLPorters/PDL-ML-Engine-TensorRT-EdgeLLM) | 2026-12-21 | none | - | [12](https://github.com/PDLPorters/PDL-ML-Engine-TensorRT-EdgeLLM/commits/HEAD) | 1 | chore: bump version to 0.017 and update Changes<br>Call trt\_edgellm::loadEdgellmPluginLib() in create and build<br>Guard LLMBuilderConfig::useTrtNativeOps via C++17 SFINAE for SDK >= 0.12<br>chore: sync PR #95 release updates from google-auth-library-perl<br>chore: bump version and Changes for release (sync galp 3b6402f5)<br>and 7 more |
| [PDL-ML-Engine-LiteRT](https://github.com/PDLPorters/PDL-ML-Engine-LiteRT) | 2026-12-11 | none | - | [9](https://github.com/PDLPorters/PDL-ML-Engine-LiteRT/commits/HEAD) | 1 | chore: bump version and Changes for release (sync galp 3b6402f5)<br>sync: ingest galp PR #69 review &amp; audit fixes (37f85c13)<br>fix: address PR #66 review feedback and trim doc filler<br>Sync Wave 1 RFC v6 updates from galp/PDL<br>Bump version to 0.012<br>and 4 more |
| [PDL-OpenCV](https://github.com/PDLPorters/PDL-OpenCV) | 2026-12-11 | 0.002 | 2026-12-11 | [2](https://github.com/PDLPorters/PDL-OpenCV/compare/0.002...HEAD) | 0 | fix the demo - #10<br>fix t/videocapture.t to not ask question with inconsistent answers - #10 |
| [pdl-linearalgebra](https://github.com/PDLPorters/pdl-linearalgebra) | 2026-12-02 | 0.437 | 2026-08-17 | [2](https://github.com/PDLPorters/pdl-linearalgebra/compare/0.437...HEAD) | 0 | add \`dTHX\` to C-Perl interfaces<br>gitignore \`\*-pp-\*.h\` |
| [pdl-book](https://github.com/PDLPorters/pdl-book) | 2026-11-24 | PDL\_Book\_20120205\_release | 2012-02-05 | [48](https://github.com/PDLPorters/pdl-book/compare/PDL_Book_20120205_release...HEAD) | 1 | Minor Corrections (#5)<br>Gassian -> Gaussian<br>normal quoting not \`'<br>thread -> broadcast<br>threadloop -> broadcastloop<br>and 43 more |
| [PDL-IO-Browser](https://github.com/PDLPorters/PDL-IO-Browser) | 2026-09-10 | 0.001 | 2024-11-26 | [1](https://github.com/PDLPorters/PDL-IO-Browser/compare/0.001...HEAD) | 2 | remove duplicate line |
| [SciPDL](https://github.com/PDLPorters/SciPDL) | 2026-08-09 | v2.104 | 2026-04-24 | [2](https://github.com/PDLPorters/SciPDL/compare/v2.104...HEAD) | 0 | Add UPGRADING.md runbook; reorganise gotchas across docs<br>Add BUILDING.md - step-by-step maintainer build guide |
| [PDL-IO-GD](https://github.com/PDLPorters/PDL-IO-GD) | 2026-05-23 | 2.103 | 2025-01-06 | [1](https://github.com/PDLPorters/PDL-IO-GD/compare/2.103...HEAD) | 0 | add error-checking for gdImageCreate\* |
| [PDL-Stats](https://github.com/PDLPorters/PDL-Stats) | 2026-05-13 | 0.856 | 2026-03-22 | [2](https://github.com/PDLPorters/PDL-Stats/compare/0.856...HEAD) | 1 | credit @duffee in Changes for #35 #36<br>Fix acf and acvf default handling (#36) |
| [pdl-graphics-plplot](https://github.com/PDLPorters/pdl-graphics-plplot) | 2026-04-19 | 0.842 | 2026-04-19 | [3](https://github.com/PDLPorters/pdl-graphics-plplot/compare/0.842...HEAD) | 0 | use loop more, and PDL\_IF\_BAD<br>adjust GenericTypes and Pars to reduce type-spec in Pars<br>add GenericTypes to all remaining pp\_def |
| [extutils-f77](https://github.com/PDLPorters/extutils-f77) | 2025-06-02 | 1.26 | 2021-02-16 | [4](https://github.com/PDLPorters/extutils-f77/compare/1.26...HEAD) | 9 | xt means no need guard on env var<br>DRY in testcompiler<br>fix uninit warning<br>.gitignore |
| [PDL-Graphics-Prima](https://github.com/PDLPorters/PDL-Graphics-Prima) | 2025-01-30 | 0.21 | 2024-04-22 | [1](https://github.com/PDLPorters/PDL-Graphics-Prima/compare/0.21...HEAD) | 2 | Documentation: Add some links |
| [PDL-Graphics-ColorSpace](https://github.com/PDLPorters/PDL-Graphics-ColorSpace) | 2025-01-19 | 0.206 | 2025-01-19 | [1](https://github.com/PDLPorters/PDL-Graphics-ColorSpace/compare/0.206...HEAD) | 0 | add xt |
| [App-Prima-REPL](https://github.com/PDLPorters/App-Prima-REPL) | 2024-06-21 | none | - | [106](https://github.com/PDLPorters/App-Prima-REPL/commits/HEAD) | 13 | fix test failure caused by Prima now swallowing $\_\[1\] changes<br>fix spellings<br>fix whitespace<br>fix MANIFEST<br>Use $PDL::VERSION to get PDL version<br>and 101 more |
| [PDLx-FFI](https://github.com/PDLPorters/PDLx-FFI) | 2022-11-03 | none | - | [1](https://github.com/PDLPorters/PDLx-FFI/commits/HEAD) | 0 | Initial skeleton |
| [Alien-FFTW3](https://github.com/PDLPorters/Alien-FFTW3) | 2021-10-30 | 0.04 | 2021-04-18 | [3](https://github.com/PDLPorters/Alien-FFTW3/compare/0.04...HEAD) | 10 | Do not try to install to prefix unless root<br>Update repo metadata for transfer to PDLPorters<br>.gitignore |
| [PDL-Fit-ExpRate](https://github.com/PDLPorters/PDL-Fit-ExpRate) | 2016-06-10 | none | - | [32](https://github.com/PDLPorters/PDL-Fit-ExpRate/commits/HEAD) | 4 | Add a README<br>Bump version for next release; tweak version specificaton to keep Module::Build happy<br>Document fit\_exp\_rate, and expand the behavior a little bit<br>Minor cleanup to Newton-method-radius demo<br>Add fix for bitnoise issues with perfect data<br>and 27 more |
| [PDL-Fit-OO](https://github.com/PDLPorters/PDL-Fit-OO) | 2015-06-18 | none | - | [21](https://github.com/PDLPorters/PDL-Fit-OO/commits/HEAD) | 1 | Some minor cleanups<br>Fix a dataflow issue with the Householder method<br>Added stringification.<br>Added lots of documentation for PDL::Fit::OO<br>Small modifications to the OO code.<br>and 16 more |
| [PDL-StatPhys-Cluster](https://github.com/PDLPorters/PDL-StatPhys-Cluster) | 2012-07-24 | release/0.001 | 2012-07-24 | [2](https://github.com/PDLPorters/PDL-StatPhys-Cluster/compare/release/0.001...HEAD) | 0 | small doc corrections.<br>README.pod and small doc corrections. |
| [PDL-SampleData](https://github.com/PDLPorters/PDL-SampleData) | 2012-01-19 | none | - | [2](https://github.com/PDLPorters/PDL-SampleData/commits/HEAD) | 0 | refresh README<br>Initial commit, so far only m51.fits is available |

Nothing to count after the latest tag (30): Alien-HDF4 0.06 (3 not counted), Alien-PLplot v0.001 (6 not counted), Alien-Proj4 2.019113 (5 not counted), PDL-Complex 2.012, PDL-DSP-Iir release/0.002, pdl-fftw3 0.204, PDL-Filter 2.098, PDL-Fit 2.101, PDL-Fit-Levmar 0.0111, PDL-Graphics-Gnuplot 2.033, PDL-Graphics-IIS 0.001 (2 not counted), PDL-Graphics-Limits 0.031, PDL-Graphics-Simple 1.017, PDL-Graphics-TriD 2.103, PDL-GSL 2.104, PDL-IO-Dicom 2.099, PDL-IO-ENVI 2.099, PDL-IO-HDF 2.005, pdl-io-hdf5 0.762, PDL-IO-IDL 2.099, PDL-Minuit 0.002, PDL-NDBin v0.029 (1 not counted), PDL-NetCDF 4.26, PDL-Opt-NonLinear 0.091, PDL-Opt-Simplex 2.098, PDL-Perldl2 2.003, PDL-Slatec 2.098, PDL-Transform-Color 1.011, PDL-Transform-Proj4 2.099, perl5-PGPLOT 2.37

No tag, and no `Makefile.PL`, `Build.PL` or `dist.ini` (2): .github, devops

## Function documentation

From 94 repositories. The lists show whether a description exists, not whether it is correct.

| Functions | Count | Meaning |
|---|---:|---|
| pdldoc | 2389 | pdldoc lists it with a description (`=for ref`) |
| pdldoc-noref | 577 | pdldoc lists it without a description; the first sentence of its POD is used here |
| pod | 210 | has POD, but outside the headings pdldoc reads |
| code | 1716 | public sub or export with no POD of its own; includes internal helpers |
| total | 4892 | |

## No pdldoc hook (20)

No `pdlpp_postamble` or `pdldoc_add` in the build files, so installing them adds nothing to pdldoc.

PDL-DSP-Windows, PDL-Fit-ExpRate, PDL-Fit-OO, PDL-Graphics-Prima, PDL-IO-Arrow, PDL-IO-DuckDB, PDL-ML-Engine-LibTorch, PDL-ML-Engine-LiteRT, PDL-ML-Engine-MLPack, PDL-ML-Engine-TensorRT, PDL-ML-Engine-TensorRT-EdgeLLM, PDL-ML-Engine-XGBoost, PDL-ML-NDArray, PDL-ML-Token-SentencePiece, PDL-ML-Vector-FAISS, PDL-Parallel-MPI, PDL-Perldl2, PDL-SampleData, PDLx-FFI, perl5-PGPLOT

## Hook present, no function listed (12)

pdldoc reads `=head2` under `=head1 FUNCTIONS`, `METHODS`, `CONSTRUCTORS` or `OPERATORS`, and found none.

PDL-Filter, PDL-IO-GGUF, PDL-IO-ONNX, PDL-ML-A2A, PDL-ML-Agent, PDL-ML-Hub, PDL-ML-MCP, PDL-ML-Metrics, PDL-ML-Preprocess, PDL-ML-Quantize, PDL-ML-Token-Tokenisers, PDL-ML-Transformers

## Functions listed, none with a description (10)

No `=for ref` line.

PDL-Graphics-Prima, PDL-IO-Matlab, PDL-IO-Protobuf, PDL-IO-Safetensors, PDL-ML, PDL-ML-Serve, PDL-ML-Vision, PDL-Perldl2, PDL-SampleData, PDL-Transform-Proj4

## Odd names (3)

PDL::Doc splits `=head2 f($x, $y)` at the comma before it removes the parentheses, so `$y)` becomes another name of `f`. These are left out of the JSON.

PDL-IO-Protobuf: `$class` `$class_or_msg` `$dest` `$field` `%opts)`, PDL-IO-Safetensors: `[\%metadata])` `\%tensors`, PDL-ML: `$package` `%opts)` `\@extensions)` `%opts)`

## .pd files read as text (3)

`PDL::PP` could not process them here, so functions that they define in loops may be missing.

PDL-DSP-Iir `iir.pd`, PDL-Fit-Levmar `levmar.pd`, PDL-Fit-OO `lib/PDL/Fit/Householder.pd`

## No issue-notify.yml (46)

No `.github/workflows/issue-notify.yml`.

Alien-Arrow, Alien-DuckDB, Alien-FAISS, Alien-libggml, Alien-libonnxruntime, Alien-LibTorch, Alien-LiteRT, Alien-MLPack, Alien-SentencePiece, Alien-TensorRT, Alien-TensorRT-EdgeLLM, Alien-XGBoost, PDL-DSP-Iir, PDL-Fit-OO, PDL-IO-Arrow, PDL-IO-DuckDB, PDL-IO-GGUF, PDL-IO-ONNX, PDL-IO-Protobuf, PDL-IO-Safetensors, PDL-ML, PDL-ML-A2A, PDL-ML-Agent, PDL-ML-Engine-LibTorch, PDL-ML-Engine-LiteRT, PDL-ML-Engine-MLPack, PDL-ML-Engine-TensorRT, PDL-ML-Engine-TensorRT-EdgeLLM, PDL-ML-Engine-XGBoost, PDL-ML-Hub, PDL-ML-MCP, PDL-ML-Metrics, PDL-ML-NDArray, PDL-ML-Preprocess, PDL-ML-Quantize, PDL-ML-RAG, PDL-ML-Serve, PDL-ML-Token-SentencePiece, PDL-ML-Token-Tokenisers, PDL-ML-Transformers, PDL-ML-Vector-FAISS, PDL-ML-Vision, PDL-Parallel-MPI, PDL-SampleData, PDL-StatPhys-Cluster, PDLx-FFI

## Not in devops data/project.yml (56)

No entry with a PDLPorters URL.

Alien-Arrow, Alien-DuckDB, Alien-FAISS, Alien-libggml, Alien-libonnxruntime, Alien-LibTorch, Alien-LiteRT, Alien-MLPack, Alien-SentencePiece, Alien-TensorRT, Alien-TensorRT-EdgeLLM, Alien-XGBoost, App-Prima-REPL, PDL-DSP-Fir, PDL-DSP-Iir, PDL-DSP-Windows, PDL-Fit-Levmar, PDL-IO-Arrow, PDL-IO-Browser, PDL-IO-Dicom, PDL-IO-DuckDB, PDL-IO-GGUF, PDL-IO-Matlab, PDL-IO-ONNX, PDL-IO-Protobuf, PDL-IO-Safetensors, PDL-ML, PDL-ML-A2A, PDL-ML-Agent, PDL-ML-Dataset, PDL-ML-Engine-LibTorch, PDL-ML-Engine-LiteRT, PDL-ML-Engine-MLPack, PDL-ML-Engine-ONNX, PDL-ML-Engine-TensorRT, PDL-ML-Engine-TensorRT-EdgeLLM, PDL-ML-Engine-XGBoost, PDL-ML-Gateway, PDL-ML-Hub, PDL-ML-MCP, PDL-ML-Metrics, PDL-ML-NDArray, PDL-ML-Preprocess, PDL-ML-Quantize, PDL-ML-RAG, PDL-ML-Serve, PDL-ML-Token-SentencePiece, PDL-ML-Token-Tokenisers, PDL-ML-Transformers, PDL-ML-Vector-FAISS, PDL-ML-Vision, PDL-NDBin, PDL-Parallel-MPI, PDL-Perldl2, PDL-StatPhys-Cluster, PDLx-FFI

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
| pdl | 8bea62f | 2026-12-27 | pdlpp_postamble | 658 | 71 | 23 | 293 |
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
| PDL-IO-ONNX | 2508f3a | 2026-12-26 | pdldoc_add | 0 | 0 | 0 | 2 |
| PDL-IO-Protobuf | b511568 | 2026-12-24 | pdldoc_add | 0 | 5 | 0 | 0 |
| PDL-IO-Safetensors | befceb4 | 2026-12-23 | pdldoc_add | 0 | 3 | 0 | 0 |
| pdl-linearalgebra | 432302a | 2026-12-02 | pdlpp_postamble+pdldoc_add | 284 | 1 | 0 | 20 |
| PDL-Minuit | 57a08b8 | 2026-03-04 | pdlpp_postamble | 8 | 0 | 0 | 10 |
| PDL-ML | 9cbcf1d | 2026-12-25 | pdldoc_add | 0 | 5 | 0 | 22 |
| PDL-ML-A2A | 7bdb025 | 2026-12-25 | pdldoc_add | 0 | 0 | 0 | 18 |
| PDL-ML-Agent | d849b3c | 2026-12-24 | pdldoc_add | 0 | 0 | 0 | 14 |
| PDL-ML-Dataset | 0c28dcd | 2026-12-26 | pdldoc_add | 21 | 0 | 0 | 0 |
| PDL-ML-Engine-LibTorch | fca51c2 | 2026-12-24 | - | 0 | 0 | 0 | 72 |
| PDL-ML-Engine-LiteRT | 1f53b26 | 2026-12-11 | - | 0 | 0 | 0 | 13 |
| PDL-ML-Engine-MLPack | ef9edaf | 2026-12-24 | - | 3 | 0 | 0 | 7 |
| PDL-ML-Engine-ONNX | 7d4d74c | 2026-12-26 | pdldoc_add | 17 | 0 | 0 | 0 |
| PDL-ML-Engine-TensorRT | 6e30c69 | 2026-12-21 | - | 0 | 0 | 0 | 13 |
| PDL-ML-Engine-TensorRT-EdgeLLM | 8e8f874 | 2026-12-21 | - | 0 | 0 | 6 | 17 |
| PDL-ML-Engine-XGBoost | 5277c60 | 2026-12-21 | - | 4 | 0 | 0 | 10 |
| PDL-ML-Gateway | 1556a25 | 2026-12-26 | pdldoc_add | 40 | 0 | 0 | 0 |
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
