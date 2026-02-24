function cat --wraps=bat
        # --style=plain removes the sidebar for a cleaner look
        # --paging=never makes it behave like actual cat (dump to stdout)
        command bat --paging=never $argv
    end
