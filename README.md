# Whisper4Delphi v1.0

Fast, 100% offline, GPU-accelerated Real-time Speech-to-Text (STT) wrapper and VCL microphone demo using  **whisper.dll** in Delphi (Delphi 11 / 12 / 13, Win64).   
            
[![Ask DeepWiki](https://deepwiki.com/badge.svg)](https://deepwiki.com/LaMitaOne/Whisper4Delphi)    
      
<img height="300" alt="Unbenannt" src="https://github.com/user-attachments/assets/7e7bd972-1da7-4219-8db0-53745541e97a" />
    
Built around a single drop-in unit (`Yutani.Audio.Whisper.pas`) with zero external Delphi dependencies, a lock-free SPSC ring buffer, energy-based VAD endpointing, and full support for `whisper.cpp` GGML models (including automatic CPU SIMD backend selection and mixed-language / code-switching recognition).     
   
- **NVIDIA CUDA / GPU DLLs (optional):** Download `whisper-bin-win-cuda-12.4.0-x64.zip` (or `cuda-11.8.0`) from [Whisper.cpp](https://github.com/ggml-org/whisper.cpp/releases/tag/b5907) and extract its DLLs (`whisper.dll`, `ggml.dll`, `ggml-cuda.dll`, `ggml-cpu.dll`, plus `cublas64_*.dll` / `cudart64_*.dll`) into `.\whisper\` — `Yutani.Audio.Whisper.pas` enables GPU acceleration by default (`AUseGPU = True`) and loads the CUDA backend automatically.      
     
Looking for offline neural Text-to-Speech to pair with Whisper? Check out Delphi-Piper-TTS for a complete offline voice assistant pipeline!    
**[PiperTTS4Delphi Wrapper](https://github.com/LaMitaOne/PiperTTS4Delphi)**     
  
---

## ✨ Core Features (`Yutani.Audio.Whisper.pas`)

- **Drop-In Single-Unit Wrapper:** Clean dynamic runtime loading of `whisper.dll` and all `ggml` CPU/GPU backend plugins from `.\whisper\` (`ggml_backend_load_all_from_path`) with automatic FPU/SSE exception masking (`SetExceptionMask`).
- **Real-Time Streaming & Lock-Free Ring Buffer:** Single-producer single-consumer (SPSC) ring buffer so real-time audio callbacks (`waveIn`, WASAPI, `miniaudio`, etc.) never block on model inference.
- **Built-In Endpointing & Partial Results:** Energy-based Voice Activity Detection (VAD) with configurable silence hang-time, live interim partial previews, and clean punctuated final transcripts.
- **Multilingual & Code-Switching Ready:** Supports `auto` language detection (including mixed German/English speech in the same session) as well as explicit language codes (`en`, `de`, `fr`, `es`, etc.).
- **Safe Shutdown & Thread Control:** Native `abort_callback` integration so running decode passes cancel immediately on `Stop` or `Destroy` without freezing the UI.
- **Precompiled Binaries & Full Source Included:** Ready-to-run `WhisperSttDemo.exe` and `whisper.dll` + `ggml-cpu-*.dll` runtimes are included in `.\whisper\`—just drop in a `.bin` model file and run.

---

## 🚀 Quick Start    
    
DLLs (included): https://github.com/ggml-org/whisper.cpp/releases/tag/b5907      
Models: https://huggingface.co/ggerganov/whisper.cpp/tree/main    
    
1. Download at least one GGML model file (`.bin`) from Hugging Face:  
   - **Recommended for fast everyday use:** `ggml-base.bin` (~142 MB, multilingual)  
   - **Recommended for higher accuracy:** `ggml-small.bin` (~466 MB, multilingual) or `ggml-large-v3-turbo-q5_0.bin` (~547 MB)   
2. Place the `.bin` model file into the `.\whisper\` folder next to `WhisperSttDemo.exe` (alongside `whisper.dll` and the `ggml*.dll` files).   
3. Launch `WhisperSttDemo.exe`, select your model and language (e.g. `auto`), and click **Start Listening**.   

    

---  
  
## 📦 Upstream Credits  
   
- Powered by **whisper.cpp** (`ggml-org/whisper.cpp`): https://github.com/ggml-org/whisper.cpp    
- Preconverted GGML models: https://huggingface.co/ggerganov/whisper.cpp/tree/main     
