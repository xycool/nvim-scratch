-- ============================================================================
-- LSP(Language Server Protocol) 및 진단 설정 (lua/lsp.lua)
-- Neovim 0.11+/0.12 네이티브 API(vim.lsp.config / vim.lsp.enable)와
-- nvim-lspconfig 기본 프리셋, mason.nvim을 조합하여 간결하게 구성합니다.
-- ============================================================================

-- Mason 초기화 (:Mason 명령으로 언어 서버/포매터/린터 설치 및 관리)
require("mason").setup()

-- LSP 및 진단 관련 핵심 키맵
vim.keymap.set("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition" })          -- 심볼 정의로 이동
vim.keymap.set("n", "<leader>f", vim.lsp.buf.format, { desc = "Format Local buffer" })    -- 현재 버퍼 코드 포매팅
vim.keymap.set("n", "df", vim.diagnostic.open_float, { desc = "Show line diagnostics" })  -- 현재 줄의 에러/경고를 플로팅 창으로 표시

-- 코드 줄 끝에 에러/경고 메시지를 인라인 가상 텍스트(virtual_text)로 표시
vim.diagnostic.config({ virtual_text = true })

-- LSP 클라이언트 기능(capabilities) 구성
-- Neovim 기본 기능에 mini.completion이 제공하는 자동완성 기능을 병합합니다.
local capabilities = vim.lsp.protocol.make_client_capabilities()
capabilities = vim.tbl_deep_extend("force", capabilities, require("mini.completion").get_lsp_capabilities())

-- 모든 언어 서버("*")에 공통 capabilities 적용
vim.lsp.config("*", { capabilities = capabilities })

-- lua_ls 개별 커스텀 설정:
-- Neovim 설정 파일 편집 시 전역 객체 `vim`을 미정의 변수 경고로 표시하지 않도록 등록
vim.lsp.config("lua_ls", {
    settings = {
        Lua = {
            diagnostics = { globals = { "vim" } },
        },
    },
})

-- 사용할 언어 서버 활성화
-- 각 서버의 기본 실행 명령 및 루트 마커 등은 nvim-lspconfig에서 자동으로 제공됩니다.
vim.lsp.enable({
    "lua_ls",        -- Lua
    "marksman",      -- Markdown
    "gopls",         -- Go
    "rust_analyzer", -- Rust
})
