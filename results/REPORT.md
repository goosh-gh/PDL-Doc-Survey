# Survey of PDL function documentation

Made 2026-12-25 by `run_survey.sh` with PDL 2.106, from 94 repositories.

The survey reads the default branch of each repository on GitHub, not the releases on CPAN. It shows whether a description exists, not whether it is correct.

| Functions | Count | Meaning |
|---|---:|---|
| pdldoc | 2315 | pdldoc lists it with a description (`=for ref`) |
| pdldoc-noref | 587 | pdldoc lists it without a description; the first sentence of its POD is used here |
| pod | 208 | has POD, but outside the headings pdldoc reads |
| code | 1751 | public sub or export with no POD of its own; includes internal helpers |
| total | 4861 | |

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

## All repositories

| Repository | Commit | Date | Hook | pdldoc | pdldoc-noref | pod | code |
|---|---|---|---|---:|---:|---:|---:|
| Alien-Arrow | 852657d | 2026-12-24 | - | 0 | 0 | 0 | 1 |
| Alien-DuckDB | 910439c | 2026-12-24 | - | 0 | 5 | 0 | 0 |
| Alien-FAISS | 575002f | 2026-12-23 | - | 0 | 0 | 0 | 1 |
| Alien-FFTW3 | df1a6bf | 2024-09-30 | - | 3 | 0 | 0 | 1 |
| Alien-HDF4 | f4033ad | 2024-09-30 | - | 0 | 0 | 0 | 0 |
| Alien-libggml | 2cf8c7e | 2026-12-24 | - | 0 | 0 | 0 | 1 |
| Alien-libonnxruntime | 1f7b785 | 2026-12-24 | - | 0 | 0 | 0 | 1 |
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
| pdl | 23ae6b6 | 2026-12-23 | pdlpp_postamble | 658 | 71 | 23 | 293 |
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
| PDL-IO-Arrow | 0caf6a2 | 2026-12-25 | - | 7 | 0 | 0 | 9 |
| PDL-IO-Browser | 0e60cce | 2026-11-12 | pdlpp_postamble | 1 | 0 | 0 | 0 |
| PDL-IO-Dicom | e4c69f4 | 2026-08-17 | pdldoc_add | 1 | 0 | 0 | 2 |
| PDL-IO-DuckDB | a0881fc | 2026-12-24 | - | 3 | 0 | 0 | 0 |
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
| PDL-ML | d521714 | 2026-12-24 | pdldoc_add | 0 | 5 | 0 | 22 |
| PDL-ML-A2A | a8eecdf | 2026-12-24 | pdldoc_add | 0 | 0 | 0 | 18 |
| PDL-ML-Agent | d849b3c | 2026-12-24 | pdldoc_add | 0 | 0 | 0 | 14 |
| PDL-ML-Dataset | 190da02 | 2026-12-24 | pdldoc_add | 0 | 0 | 0 | 17 |
| PDL-ML-Engine-LibTorch | fca51c2 | 2026-12-24 | - | 0 | 0 | 0 | 72 |
| PDL-ML-Engine-LiteRT | 1f53b26 | 2026-12-11 | - | 0 | 0 | 0 | 13 |
| PDL-ML-Engine-MLPack | ef9edaf | 2026-12-24 | - | 3 | 0 | 0 | 7 |
| PDL-ML-Engine-ONNX | 13f99be | 2026-12-24 | - | 4 | 0 | 0 | 10 |
| PDL-ML-Engine-TensorRT | 6e30c69 | 2026-12-21 | - | 0 | 0 | 0 | 13 |
| PDL-ML-Engine-TensorRT-EdgeLLM | 8e8f874 | 2026-12-21 | - | 0 | 0 | 6 | 17 |
| PDL-ML-Engine-XGBoost | 5277c60 | 2026-12-21 | - | 4 | 0 | 0 | 10 |
| PDL-ML-Gateway | 7661362 | 2026-12-24 | pdldoc_add | 0 | 10 | 0 | 12 |
| PDL-ML-Hub | 522ab7f | 2026-12-24 | pdldoc_add | 0 | 0 | 0 | 7 |
| PDL-ML-MCP | 1a60673 | 2026-12-24 | pdldoc_add | 0 | 0 | 0 | 16 |
| PDL-ML-Metrics | 915f6cd | 2026-12-24 | pdldoc_add | 0 | 0 | 0 | 9 |
| PDL-ML-NDArray | de7532f | 2026-12-24 | - | 0 | 0 | 0 | 66 |
| PDL-ML-Preprocess | 17a742a | 2026-12-24 | pdldoc_add | 0 | 0 | 0 | 7 |
| PDL-ML-Quantize | 6420717 | 2026-12-24 | pdldoc_add | 0 | 0 | 0 | 33 |
| PDL-ML-RAG | 2de0401 | 2026-12-24 | pdldoc_add | 3 | 0 | 0 | 11 |
| PDL-ML-Serve | 16f6758 | 2026-12-24 | pdldoc_add | 0 | 3 | 0 | 31 |
| PDL-ML-Token-SentencePiece | fb5a143 | 2026-12-21 | - | 0 | 0 | 0 | 5 |
| PDL-ML-Token-Tokenisers | 5a38f39 | 2026-12-24 | pdldoc_add | 0 | 0 | 0 | 6 |
| PDL-ML-Transformers | 1bc3c4b | 2026-12-24 | pdldoc_add | 0 | 0 | 0 | 13 |
| PDL-ML-Vector-FAISS | 1948b4b | 2026-12-24 | - | 2 | 0 | 0 | 4 |
| PDL-ML-Vision | 70ba7ca | 2026-12-24 | pdldoc_add | 0 | 5 | 0 | 16 |
| PDL-NDBin | 78fe04f | 2026-11-23 | pdlpp_postamble | 6 | 53 | 2 | 0 |
| PDL-NetCDF | 721618e | 2026-11-19 | pdlpp_postamble | 22 | 0 | 0 | 0 |
| PDL-OpenCV | 630152c | 2026-12-11 | pdlpp_postamble | 269 | 10 | 0 | 3 |
| PDL-Opt-NonLinear | 66bc574 | 2026-12-23 | pdlpp_postamble | 13 | 0 | 0 | 4 |
| PDL-Opt-Simplex | fe2c8e6 | 2026-08-17 | pdldoc_add | 1 | 0 | 0 | 7 |
| PDL-Parallel-MPI | 12d7405 | 2026-12-25 | - | 0 | 0 | 9 | 2 |
| PDL-Perldl2 | 85ebe6f | 2026-03-08 | - | 0 | 2 | 0 | 8 |
| PDL-SampleData | e70e017 | 2012-01-19 | - | 0 | 3 | 0 | 0 |
| PDL-Slatec | b9d25a1 | 2026-03-22 | pdlpp_postamble | 12 | 9 | 0 | 1 |
| PDL-StatPhys-Cluster | 76116ea | 2012-07-24 | pdlpp_postamble | 2 | 0 | 0 | 0 |
| PDL-Stats | 7c24c68 | 2026-12-23 | pdlpp_postamble | 64 | 11 | 0 | 5 |
| PDL-Transform-Color | df7e481 | 2026-08-17 | pdldoc_add | 16 | 1 | 0 | 9 |
| PDL-Transform-Proj4 | d1146e6 | 2026-02-26 | pdlpp_postamble | 0 | 184 | 1 | 9 |
| PDLx-FFI | 0253efc | 2022-11-03 | - | 0 | 0 | 0 | 0 |
| perl5-PGPLOT | 471b6bb | 2026-11-06 | - | 50 | 5 | 8 | 194 |
