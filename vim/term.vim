function! TermSend(msg) abort
  let l:bufnums = tabpagebuflist()
  let l:termnums = filter(l:bufnums, 'bufname(v:val)[0] == "!"')
  if len(l:termnums) > 0
    call term_sendkeys(l:termnums[0], a:msg)
  else
    echo 'no terminal'
  endif
endfunction

" repeat last command
nmap ä :call TermSend("\x10\r")<CR>

" send yanked text to terminal
nmap Ä :call TermSend(getreg('"'))<CR>

" send current line to terminal and move to next line
nmap ö yy:call TermSend(getreg('"'))<CR><CR>

" send current line to terminal without leading whitespace and move to next line
nmap Ö yy:call TermSend(trim(getreg('"'), ' '))<CR><CR>
