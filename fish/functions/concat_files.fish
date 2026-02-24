function concat_files --description 'Concatenate files with headers, optionally respecting gitignore and manual excludes'
    # 1. Parse Arguments
    # -a or --all: disable the gitignore filter
    # -i or --ignore: specify patterns to exclude (can be used multiple times)
    argparse 'a/all' 'i/ignore=+' -- $argv
    or return
    
    set -l target_dir "."
    if test (count $argv) -gt 0
        set target_dir $argv[1]
    end
    
    # Helper function to print files in the requested format
    function _print_file_content
        set -l file $argv[1]
        # Skip binary files to avoid terminal corruption
        if grep -qI "." "$file" 2>/dev/null; or test ! -s "$file"
            echo "$file:"
            cat "$file"
            # Ensure there is a newline between files if the file doesn't end with one
                        if test -s "$file" -a (tail -c 1 "$file" | wc -l) -eq 0
                                echo "" 
                        end
                end
        end
        
        # 2. Strategy A: Use 'fd' (Fastest & Best gitignore support)
        if type -q fd
                set -l fd_opts "--type" "f"
                
                if set -q _flag_all
                        set -a fd_opts "--no-ignore" "--hidden"
                end
        
                # Add manual ignore patterns
                for pattern in $_flag_ignore
                        set -a fd_opts "--exclude" $pattern
                end
            
                fd $fd_opts . $target_dir | while read -l file
                        _print_file_content "$file"
                end
                return
        end      
end
