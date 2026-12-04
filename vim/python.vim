command! Format !uv run ruff format %

augroup python
  autocmd!
  autocmd FileType python setl makeprg=uv\ run\ ruff\ check\ --output-format\ concise\ % errorformat=%f:%l:%c:\ %m
augroup END
