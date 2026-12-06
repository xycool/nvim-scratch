-- ============================================================================
-- 기본 에디터 옵션 및 자동 명령 설정 (lua/options.lua)
-- ============================================================================

-- 내장 파일 탐색기(netrw) 상단에 표시되는 도움말 배너 숨김
vim.g.netrw_banner = 0

-- 줄 번호 표시 설정 (하이브리드 모드)
-- 현재 커서가 있는 줄은 절대 줄 번호, 나머지 줄은 커서 기준 상대 줄 번호로 표시합니다.
-- (예: 5j, 10k 등 상대 거리 이동 시 매우 유용)
vim.opt.nu = true
vim.opt.relativenumber = true

-- 들여쓰기 및 탭 설정 (공백 4칸 기준)
vim.opt.tabstop = 4        -- 파일 내 탭(\t) 문자를 화면에 표시할 너비
vim.opt.softtabstop = 4    -- 편집 중 Tab / Backspace 키 입력 시 이동하는 칸 수
vim.opt.shiftwidth = 4     -- 자동 들여쓰기 및 >> / << 명령 시 이동하는 칸 수
vim.opt.expandtab = true   -- 탭 입력 시 실제 탭 문자 대신 공백(Space)으로 변환

-- 줄바꿈, 자동 들여쓰기, 실시간 치환 미리보기
vim.opt.wrap = false         -- 화면 너비를 초과하는 긴 줄의 자동 줄바꿈 비활성화
vim.opt.smartindent = true   -- 코드 블록 구조에 맞춘 스마트 자동 들여쓰기 활성화
vim.opt.inccommand = "split" -- :s 치환 명령 작성 중 변경될 내용을 하단 분할 창에서 실시간 미리보기

-- 창 분할 기본 방향
vim.opt.splitbelow = true  -- 수평 분할(:split) 시 새 창을 아래쪽에 열기
vim.opt.splitright = true  -- 수직 분할(:vsplit) 시 새 창을 오른쪽에 열기

-- 검색 동작 설정
vim.opt.ignorecase = true  -- 검색 시 기본적으로 대소문자 구분 무시
vim.opt.smartcase = true   -- 검색어에 대문자가 1개 이상 포함되면 대소문자를 구분하여 검색

-- 상태줄(Statusline) 표시 방식
-- 3: 여러 창을 분할하더라도 하단에 전역(Global) 상태줄을 하나만 깔끔하게 표시
vim.opt.laststatus = 3

-- 스왑/백업 파일 비활성화 및 영구 Undo(실행 취소) 이력 저장
vim.opt.swapfile = false   -- .swp 스왑 파일 생성 안 함
vim.opt.backup = false     -- 백업 파일 생성 안 함
-- Undo 이력을 Neovim 데이터 디렉토리(stdpath("data")/undodir)에 영구 저장
vim.opt.undodir = vim.fn.stdpath("data") .. "/undodir"
vim.opt.undofile = true    -- 파일을 닫았다가 다시 열어도 실행 취소 이력 유지 (undotree와 연계)

-- 자동완성 팝업 및 메시지 동작 설정
-- menuone: 후보가 1개뿐이어도 팝업 메뉴 표시
-- noselect: 첫 번째 후보를 자동 선택하지 않고 사용자가 직접 선택
-- fuzzy: 퍼지 매칭 지원
-- nosort: 완료 소스가 제공한 정렬 순서를 그대로 유지
vim.opt.completeopt = "menuone,noselect,fuzzy,nosort"
vim.opt.shortmess:append("c") -- 자동완성 관련 불필요한 안내 메시지(예: match 1 of 2) 숨김

-- 시스템 클립보드 및 파일명 인식 확장
vim.opt.clipboard:append("unnamedplus") -- Neovim 복사/붙여넣기를 OS 시스템 클립보드와 연동
vim.opt.isfname:append("@-@")           -- 파일 경로 인식 문자에 '@' 포함 (gf 이동 시 유용)

-- 커서 및 스크롤 여백 설정
vim.opt.guicursor = ""     -- 모든 모드(Normal/Insert/Visual 등)에서 블록 커서 유지
vim.opt.scrolloff = 8      -- 위/아래 스크롤 시 커서 주변으로 최소 8줄의 여유 공간 확보

-- 가이드라인 및 사인 컬럼 설정
vim.opt.colorcolumn = "0"  -- 세로 열 가이드라인 비활성화
vim.opt.signcolumn = "yes" -- 좌측 사인 컬럼(LSP 에러, Git diff 아이콘 영역)을 항상 고정 표시해 화면 흔들림 방지

-- 텍스트 복사(Yank) 시 복사된 영역을 잠시 하이라이트하여 시각적 피드백 제공
vim.api.nvim_create_autocmd("TextYankPost", {
    desc = "Highlight when yanking (copying) text",
    callback = function()
        -- Neovim 0.11+에서는 vim.highlight.on_yank 대신 vim.hl.on_yank 사용
        vim.hl.on_yank()
    end,
})
