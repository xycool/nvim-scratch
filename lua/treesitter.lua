-- ============================================================================
-- Treesitter 파서 설치 및 구문 강조 설정 (lua/treesitter.lua)
-- nvim-treesitter의 신규 'main' 브랜치와 Neovim 네이티브 vim.treesitter API를 사용합니다.
-- (구버전 master 브랜치의 nvim-treesitter.configs.setup 방식 대체)
-- ============================================================================

local treesitter = require("nvim-treesitter")

-- 자동으로 설치를 보장할 언어별 Treesitter 파서 목록
local ensure_installed = {
    "go", "rust", "typescript", "javascript", "tsx",
    "html", "css", "json", "bash",
    "http", "dockerfile",
}

-- 목록에 지정된 파서들이 설치되어 있지 않으면 설치 진행
treesitter.install(ensure_installed)

-- 파일이 열려 FileType이 결정될 때마다 Neovim 네이티브 Treesitter 하이라이팅 자동 활성화
vim.api.nvim_create_autocmd("FileType", {
    pattern = "*",
    callback = function(args)
        local buf = args.buf
        local ft = vim.bo[buf].filetype

        -- 현재 파일 타입(filetype)에 대응하는 Treesitter 언어 이름 조회
        local lang = vim.treesitter.language.get_lang(ft)
        if not lang then
            return
        end

        -- 해당 언어의 파서가 실제로 설치되어 로드 가능한지 pcall로 안전하게 확인
        local ok_add = pcall(vim.treesitter.language.add, lang)
        if not ok_add then
            return
        end

        -- 현재 버퍼에 Neovim 내장 Treesitter 구문 강조 시작 (오류 발생 시 무시)
        pcall(vim.treesitter.start, buf, lang)
    end,
})
