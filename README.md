# 🚀 Seokson's Neovim (v0.12.0)

C++ 개발 및 42서울 과제 수행에 최적화된 현대적인 Neovim 설정입니다.  
**Neovim v0.12.0**의 최신 기능(Native Inlay Hints, LuaJIT 최적화)을 온전히 활용합니다.

---

## 📂 설정 구조 (Structure)

```text
~/.config/nvim/
├── init.lua                # 메인 진입점 (lazy.nvim 로드)
├── lua/
│   ├── config/             # 핵심 기본 설정
│   │   ├── options.lua     # UI, 인덴트 등 기본 옵션
│   │   ├── keymaps.lua     # 전역 단축키
│   │   └── autocmds.lua    # 자동 실행 명령
│   ├── plugins/            # 플러그인 모듈 (lazy.nvim)
│   │   ├── lsp.lua         # LSP (clangd, pyright 등)
│   │   ├── cpp.lua         # C++, DAP, 스니펫 (OCF)
│   │   ├── format.lua      # Conform.nvim (코드 정렬)
│   │   ├── oil.lua         # Oil.nvim (파일 편집 탐색기)
│   │   ├── gitsigns.lua    # Git 상태 시각화
│   │   └── ...             # UI, Telescope, Treesitter 등
│   └── features/           # ctags 등 부가 기능
└── ftplugin/               # 언어별 전용 설정 (c, cpp)
```

---

## 🛠️ 핵심 플러그인 및 기능 (Plugins)

### 1. LSP & 개발 보조
*   **LSP Config**: `clangd`를 통한 강력한 C++ 정적 분석 및 자동완성.
*   **Native Inlay Hints**: (v0.12.0 신규) 코드 위에 변수 타입과 매개변수 이름을 실시간으로 표시.
*   **Conform.nvim**: 저장 시 자동 포맷팅 대신 필요할 때만 `<leader>cf`로 코드 정렬 (`clang-format` 연동).
*   **LuaSnip**: `class42` (OCF 클래스 생성), `gs` (게터/세터 생성) 등 42 전용 스니펫 제공.

### 2. 탐색 및 편집
*   **Oil.nvim**: 파일 탐색기를 텍스트 버퍼처럼 다루어 파일명 일괄 변경, 삭제 등을 수행.
*   **Telescope**: 파일, 문자열(Grep), 심볼 등을 초고속으로 검색.
*   **Ouroboros**: `<A-o>` 단축키로 헤더(`.hpp`)와 소스(`.cpp`) 파일을 즉시 스위칭.
*   **Gitsigns**: 코드 좌측에 변경점 표시 및 변경 부분 미리보기(`preview_hunk`).

### 3. 디버깅 (DAP)
*   **nvim-dap**: `codelldb`를 이용한 C++ 디버깅 (브레이크포인트, 변수 추적).
*   **nvim-dap-ui**: 디버깅 상태를 한눈에 보여주는 전용 UI.

---

## ⌨️ 주요 단축키 (Keybindings)

모든 단축키는 `Space` (Leader) 키로 시작하며, `which-key` 팝업을 통해 언제든 확인할 수 있습니다.

### 🔍 탐색 & 검색 (`<leader>f`, `<leader>s`)
| 키맵 | 설명 |
| :--- | :--- |
| `<leader>ff` | 프로젝트 내 파일 찾기 |
| `<leader>sg` | 프로젝트 전체 문자열 검색 (Grep) |
| `<leader>e` | NvimTree (사이드바 탐색기) 토글 |
| `<leader>o` | Oil.nvim (파일 편집 탐색기) 열기 |
| `<leader>fk` | 전체 키맵 검색 (Telescope) |

### 💻 코드 편집 & LSP (`<leader>c`, `<leader>g`)
| 키맵 | 설명 |
| :--- | :--- |
| `<leader>cf` | **코드 포맷팅 (정렬)** - manual |
| `<leader>ca` | LSP 코드 액션 (Quick fix) |
| `<leader>rn` | 심볼 이름 변경 (Rename) |
| `<leader>cs` | 코드 구조 보기 (Outline) |
| `<leader>gs` | C++ 게터/세터 선언 생성 |
| `<leader>gf` | C++ 구현부(.cpp) 자동 생성 |
| `gd` / `gr` | 정의로 이동 / 참조 찾기 |

### 🐞 디버깅 (`<leader>d` / F-Keys)
| 키맵 | 설명 |
| :--- | :--- |
| `<F5>` | 디버그 시작 / 계속 |
| `<F10>` / `<F11>` | Step Over / Step Into |
| `<leader>db` | 중단점(Breakpoint) 토글 |
| `<leader>du` | 디버그 UI 토글 |

### 🌿 Git 관리 (`<leader>v`)
| 키맵 | 설명 |
| :--- | :--- |
| `<leader>vp` | 현재 변경 부분(Hunk) 미리보기 |
| `<leader>vs` | 변경 부분 스테이징 (Stage) |
| `<leader>vb` | 현재 줄 수정 이력 확인 (Blame) |
| `]c` / `[c` | 다음/이전 변경 지점으로 이동 |

---

## 🇫 42 Seoul 특화 기능
*   **`<leader>hh`**: 42 표준 헤더 삽입 (`Stdheader`).
*   **스니펫 (`class42`)**: Orthodox Canonical Form을 따르는 클래스 틀 자동 생성.
*   **헤더 자동 인식**: 프로젝트 루트에 `include/` 폴더가 있으면 `clangd`가 자동으로 인식하여 컴파일 에러를 방지합니다.

---

## 🚀 이식 및 설치 가이드 (Migration & Installation)

다른 PC(Debian/Ubuntu)에서도 현재와 동일한 환경을 구축하는 방법입니다.

### 1. 시스템 필수 패키지 설치
터미널에서 아래 명령어를 실행하여 Neovim과 플러그인 구동에 필요한 기본 도구들을 설치합니다.
```bash
sudo apt update
sudo apt install -y git curl unzip build-essential ripgrep fd-find python3-pip nodejs npm clangd clang-format
```

### 2. 설정 복제 및 적용
기존의 Neovim 설정을 백업하고 현재 설정을 가져옵니다.
```bash
# 기존 설정 백업 (선택)
mv ~/.config/nvim ~/.config/nvim_old

# 설정 복제 (본인의 저장소 주소 사용)
git clone <your-repo-url> ~/.config/nvim
```

### 3. 초기 실행 및 자동 설치
Neovim을 실행하면 `lazy.nvim`과 `mason-tool-installer`가 모든 플러그인과 도구(LSP, DAP, Formatter)를 자동으로 내려받습니다.
```bash
nvim
```
*   **완전 자동화**: 첫 실행 시 하단에 설치 메시지가 나타나며, `clangd`, `codelldb`, `clang-format`, `stylua` 등이 자동으로 구성됩니다. 별도로 `:MasonInstall`을 입력할 필요가 없습니다.
*   설치가 완료되면 `:Lazy sync`를 실행하여 모든 플러그인을 최신 상태로 맞춥니다.

---

## ⚙️ 마이그레이션 노트 (v0.12.0)
- `init.lua`: `set_log_level` 관련 구식 API 제거 완료.
- `lsp.lua`: v0.12.0 네이티브 인레이 힌트 연동 완료.
- `treesitter.lua`: 최신 API 구조(`nvim-treesitter.configs` 대응)로 리팩토링 완료.
