-- ============================================================================
-- 사용자 정의 커맨드 (lua/commands.lua)
-- Neovim 0.12 내장 패키지 매니저(vim.pack)를 커맨드라인에서 간편하게 제어합니다.
-- ============================================================================

-- :PackAdd <플러그인1> [플러그인2 ...]
-- 하나 이상의 플러그인을 vim.pack.add()로 추가합니다. (nargs = "+": 인자 1개 이상 필수)
vim.api.nvim_create_user_command("PackAdd", function(opts)
    vim.pack.add(opts.fargs)
end, { nargs = "+", desc = "Add plugins (:PackAdd user/repo1 user/repo2)" })

-- :PackDel <플러그인1> [플러그인2 ...]
-- 설치된 플러그인을 vim.pack.del()로 삭제합니다.
-- 참고: 삭제/업데이트용 내장 커맨드는 Neovim 0.13 Nightly에서 기본 제공될 예정입니다.
vim.api.nvim_create_user_command("PackDel", function(opts)
    vim.pack.del(opts.fargs)
end, { nargs = "+", desc = "Delete plugins (:PackDel plugin1 plugin2)" })

-- :PackUpdate [플러그인1 플러그인2 ...]
-- 인자가 없으면 모든 플러그인을 업데이트하고, 인자가 주어지면 해당 플러그인만 업데이트합니다.
-- (nargs = "*": 인자 0개 이상 허용)
vim.api.nvim_create_user_command("PackUpdate", function(opts)
    -- 공백이 아닌 인자가 전달되었는지 확인
    if opts.args:match("%S") then
        -- 공백 기준으로 플러그인 이름 목록 분리
        local plugins = vim.split(opts.args, "%s+", { trimempty = true })
        -- 지정된 플러그인만 선택 업데이트
        vim.pack.update(plugins)
    else
        -- 전체 플러그인 업데이트
        vim.pack.update()
    end
end, { nargs = "*", desc = "Update all plugins or specific ones" })
