-- ============================================================================
-- Neovim 0.12 미니멀 설정 진입점 (init.lua)
-- 참고 영상: How To Setup Minimal Neovim 0.12 Config Guide From Scratch (Seth Phaeno)
-- ============================================================================

-- Neovim 0.12의 실험적 차세대 UI(ui2) 활성화
-- 커맨드라인 하이라이팅, 버퍼 기반 메시지/페이저 처리 등을 개선하여
-- "Press ENTER" 프롬프트로 작업 흐름이 끊기는 현상을 줄여줍니다.
require("vim._core.ui2").enable({})

-- 기본 에디터 옵션 및 텍스트 복사(yank) 하이라이트 설정 로드 (lua/options.lua)
require("options")

-- 리더 키(<leader>) 및 커스텀 키매핑 로드 (lua/keymaps.lua)
-- 주의: 플러그인 키매핑이 <leader>를 참조하므로 pack.lua보다 먼저 로드해야 합니다.
require("keymaps")

-- 내장 패키지 매니저(vim.pack)용 사용자 정의 명령어 로드 (lua/commands.lua)
require("commands")

-- vim.pack 기반 플러그인 설치 및 mini.nvim / vim-fugitive 설정 로드 (lua/pack.lua)
require("pack")

-- nvim-treesitter 파서 설치 및 네이티브 구문 강조 설정 로드 (lua/treesitter.lua)
require("treesitter")

-- Mason 및 Neovim 네이티브 LSP(vim.lsp.config / vim.lsp.enable) 설정 로드 (lua/lsp.lua)
require("lsp")

-- pack.lua에서 설치한 moonfly 컬러스킴 적용 (플러그인 로드 이후에 호출)
vim.cmd.colorscheme("moonfly")
