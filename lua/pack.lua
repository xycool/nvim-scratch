-- ============================================================================
-- 플러그인 관리 및 설정 (lua/pack.lua)
-- Neovim 0.12 내장 패키지 매니저(vim.pack)를 사용해 외부 매니저(lazy.nvim 등) 없이
-- 최소한의 핵심 플러그인만 설치하고 구성합니다.
-- ============================================================================

-- 1. 플러그인 목록 선언 및 자동 설치/로드
vim.pack.add({
    "https://github.com/bluz71/vim-moonfly-colors",                               -- 다크 테마 컬러스킴 (moonfly)
    "https://github.com/nvim-mini/mini.nvim",                                     -- 경량 올인원 모듈 컬렉션 (files, pick, completion 등)
    "https://github.com/rafamadriz/friendly-snippets",                            -- 다양한 언어용 코드 스니펫 모음 (mini.snippets에서 사용)
    { src = "https://github.com/nvim-treesitter/nvim-treesitter", branch = "main" }, -- Neovim 0.12 호환 main 브랜치 Treesitter 파서 관리
    "https://github.com/neovim/nvim-lspconfig",                                   -- 각 언어 서버의 기본 LSP 설정 프리셋 제공
    "https://github.com/mason-org/mason.nvim",                                    -- LSP 서버/포매터/린터 설치 및 관리 UI (:Mason)
    "https://github.com/tpope/vim-fugitive",                                      -- 강력한 Git 통합 플러그인 (:Git, :Gvdiffsplit 등)
})

-- ============================================================================
-- 2. mini.files : 버퍼 편집 방식의 경량 파일 탐색기
-- ============================================================================
local MiniFiles = require("mini.files")
MiniFiles.setup({
    mappings = {
        go_in = "<CR>",     -- Enter: 디렉토리 진입 또는 파일 열기
        go_in_plus = "L",   -- L: 진입 후 파일이면 탐색기 창 자동 닫기
        go_out = "_",       -- _: 상위 디렉토리로 이동
        go_out_plus = "H",  -- H: 상위 디렉토리로 이동하며 하위 미리보기 열 닫기
    },
})

-- '-': 기본 위치(작업 디렉토리 또는 마지막 위치)에서 파일 탐색기 열기
vim.keymap.set("n", "-", "<cmd>lua MiniFiles.open()<CR>", { desc = "Toggle mini file explorer" })
-- '<leader>-': 현재 열린 버퍼의 파일 위치를 기준으로 탐색기를 열고 cwd까지 트리 표시
vim.keymap.set("n", "<leader>-", function()
    MiniFiles.open(vim.api.nvim_buf_get_name(0), false)
    MiniFiles.reveal_cwd()
end, { desc = "Toggle into currently opened file" })

-- ============================================================================
-- 3. mini.notify : 비동기 알림 표시 UI
-- ============================================================================
require("mini.notify").setup({
    -- 타임스탬프 등 부가 정보 없이 알림 메시지 본문(notif.msg)만 간결하게 출력
    content = {
        format = function(notif)
            return notif.msg
        end,
    },
})

-- ============================================================================
-- 4. mini.cmdline : 커맨드라인 자동완성 및 입력 보조
-- ============================================================================
require("mini.cmdline").setup({
    -- 오타 자동 교정 기능은 의도치 않은 명령어 변환을 방지하기 위해 비활성화
    autocorrect = { enable = false }
})

-- ============================================================================
-- 5. mini.surround : 괄호, 따옴표, 태그 등 감싸기(Surrounding) 편집
-- ============================================================================
require("mini.surround").setup()
-- 기본 키맵 요약 (Default Keymaps)
-- | `sa`      | 감싸기 추가 (예: `saiw"` 로 단어에 따옴표 추가) |
-- | `sd`      | 감싸기 삭제 (예: `sd"` 로 따옴표 제거)          |
-- | `sr`      | 감싸기 교체 (예: `sr"'` 로 쌍따옴표를 홑따옴표로) |
-- | `sf`      | 오른쪽에서 감싸기 찾기                           |
-- | `sF`      | 왼쪽에서 감싸기 찾기                             |
-- | `sh`      | 감싸기 영역 하이라이트                           |
-- | `sn`      | 탐색할 주변 줄 수(`n_lines`) 변경                |
-- | `l` / `n` | 이전(last) / 다음(next) 대상 지정 접미사         |

-- ============================================================================
-- 6. mini.pick & mini.extra : 경량 퍼지 파인더 및 확장 피커
-- ============================================================================
local MiniPick = require("mini.pick")
local MiniExtra = require("mini.extra")
MiniPick.setup()
MiniExtra.setup()

-- 기본 내장 피커 키맵
vim.keymap.set("n", "<leader>pf", function() MiniPick.builtin.files() end, { desc = "Mini File Picker" })                                        -- 프로젝트 파일 검색
vim.keymap.set("n", "<leader>ps", function() MiniPick.builtin.grep({ pattern = vim.fn.expand("<cword>") }) end, { desc = "Grep word/Search word" }) -- 커서 아래 단어 전체 grep 검색
vim.keymap.set("n", "<leader>vh", function() MiniPick.builtin.help() end, { desc = "Mini Help" })                                                 -- Neovim 도움말 태그 검색

-- mini.extra 확장 피커 키맵
vim.keymap.set("n", "<leader>xx", function() MiniExtra.pickers.diagnostic() end, { desc = "Mini Picker Diagnostics" }) -- 전체 LSP 진단(에러/경고) 목록 검색
vim.keymap.set("n", "<leader>pk", function() MiniExtra.pickers.keymaps() end, { desc = "Search keymaps" })             -- 등록된 키맵 검색

-- ============================================================================
-- 7. mini.completion : 자동완성 엔진
-- ============================================================================
require("mini.completion").setup({
    lsp_completion = {
        -- LSP 서버가 연결되면 자동으로 LSP 기반 자동완성 기능 연동
        auto_setup = true,
    }
})

-- ============================================================================
-- 8. mini.snippets : 스니펫 엔진 (friendly-snippets 연동)
-- ============================================================================
local MiniSnippets = require("mini.snippets")
MiniSnippets.setup({
    snippets = {
        -- 현재 파일 언어에 맞는 스니펫을 friendly-snippets 등에서 자동 로드
        MiniSnippets.gen_loader.from_lang(),
    },
})
-- 스니펫을 인프로세스 LSP 서버로 노출하여 mini.completion의 LSP 자동완성 팝업에 통합
-- match = false: 필터링은 자동완성 엔진(mini.completion) 쪽에 위임
MiniSnippets.start_lsp_server({ match = false })

-- ============================================================================
-- 9. mini.diff & vim-fugitive : Git 변경 사항 표시 및 워크플로우
-- ============================================================================
local MiniDiff = require("mini.diff")
MiniDiff.setup({
    -- 사인 컬럼에 Git 변경 사항(추가/수정/삭제) 표시
    -- index = false: 스테이징(index) 기준이 아닌 작업 트리 기준으로 변경 사항 추적
    source = MiniDiff.gen_source.git({ index = false }),
})

-- <leader>gg: 새 탭을 열고 Fugitive :Git 상태 창을 전체 화면(:only)으로 표시
vim.keymap.set("n", "<leader>gg", "<cmd>tabnew | Git | only<cr>", { desc = "Fugitive Full Page New Tab" })
-- <leader>gd: 현재 파일의 Git 변경 사항을 수직 분할(:Gvdiffsplit)로 비교
vim.keymap.set("n", "<leader>gd", "<cmd>Gvdiffsplit<CR>", { desc = "Git diff split" })
