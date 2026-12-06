-- ============================================================================
-- 키매핑 설정 (lua/keymaps.lua)
-- ============================================================================

-- 리더 키(<leader>)를 스페이스바로 설정
-- 주의: <leader>를 사용하는 모든 매핑보다 먼저 선언되어야 합니다.
vim.g.mapleader = " "

-- [레지스터 보호] 비주얼 모드(x)에서 선택 영역 위에 붙여넣기할 때
-- 덮어씌워지는 기존 텍스트를 블랙홀 레지스터("_ )로 버려, 복사해둔 내용이 덮어쓰이지 않게 유지
vim.keymap.set("x", "p", [["_dP]], { desc = "Paste over selection without losing yanked text" })

-- [레지스터 보호] Normal/Visual 모드에서 <leader>d로 삭제 시
-- 삭제한 텍스트를 클립보드/레지스터에 저장하지 않고 블랙홀 레지스터("_ )로 버림
vim.keymap.set({ "n", "v" }, "<leader>d", [["_d]], { desc = "Delete without yanking" })

-- Insert 모드에서 Ctrl-c를 Esc와 동일하게 동작하도록 매핑 (InsertLeave 이벤트 정상 발생)
vim.keymap.set("i", "<C-c>", "<Esc>")
-- Normal 모드에서 Ctrl-c로 검색 하이라이트 즉시 해제
vim.keymap.set("n", "<C-c>", ":nohl<CR>", { desc = "Clear search highlighting", silent = true })

-- Visual 모드에서 선택한 블록을 아래(J)/위(K)로 이동하고,
-- 자동 들여쓰기(=)를 적용한 뒤 선택 영역(gv)을 그대로 유지
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", { desc = "moves lines down in visual selection" })
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", { desc = "moves lines up in visual selection" })

-- Visual 모드에서 내어쓰기(<)/들여쓰기(>) 후에도 선택 영역(gv) 유지 (연속 조절에 편리)
vim.keymap.set("v", "<", "<gv", { desc = "Unindent and keep selection" })
vim.keymap.set("v", ">", ">gv", { desc = "Indent and keep selection" })

-- 아래 줄을 현재 줄에 합칠(J) 때, 마크 z에 현재 커서 위치를 저장(mz)했다가 복원(`z)하여 커서 고정
vim.keymap.set("n", "J", "mzJ`z", { desc = "Join lines without moving cursor" })

-- 반 페이지 아래(<C-d>)/위(<C-u>)로 스크롤한 뒤 화면 중앙(zz)에 커서 정렬
vim.keymap.set("n", "<C-d>", "<C-d>zz", { desc = "move down in buffer with cursor centered" })
vim.keymap.set("n", "<C-u>", "<C-u>zz", { desc = "move up in buffer with cursor centered" })

-- 다음(n)/이전(N) 검색 결과로 이동 후 화면 중앙 정렬(zz) 및 접힌 폴드 펼치기(zv)
vim.keymap.set("n", "n", "nzzzv", { desc = "Next search result cursor centered" })
vim.keymap.set("n", "N", "Nzzzv", { desc = "Previous search result cursor centered" })

-- 현재 커서 아래의 단어(<C-r><C-w>)를 파일 전체(%s)에서 일괄 치환하는 명령어 자동 입력
-- g: 한 줄 내 모든 일치 항목 치환 / I: 대소문자 구분 / <Left>x3: 바꿀 문자열 입력 위치로 커서 이동
vim.keymap.set("n", "<leader>s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]], { desc = "Replace word cursor is on globally" })

-- 현재 열린 파일(%)에 실행 권한(+x) 부여 (주로 쉘 스크립트 작성 시 Linux/macOS 환경에서 사용)
vim.keymap.set("n", "<leader>X", "<cmd>!chmod +x %<CR>", { silent = true, desc = "makes file executable" })

-- Neovim 0.12 내장 :restart 명령으로 Neovim 세션과 설정을 즉시 재시작
vim.keymap.set("n", "<leader>re", "<cmd>restart<cr>", { desc = "Restart config :restart)" })

-- Neovim 0.12 내장 Undotree 토글
-- 기본 번들 패키지(nvim.undotree)를 필요 시점에 동적 로드(packadd)한 뒤 Undo 트리 창을 엽니다.
vim.keymap.set("n", "<leader>u", function()
    vim.cmd.packadd("nvim.undotree")
    require("undotree").open()
end, { desc = "Toggle Builtin Undotree" })
