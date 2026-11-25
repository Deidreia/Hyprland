
# Checks file type, and does what is needed to (compile and) run the given document
function run
  # Get extension
  set extension (string match -r "\..+" "$argv[1]")

  
  # match on .js file extension
  if string match -q "$extension" = ".js"
    command node $argv[1..]
  
  
  # match on .ts file extension
  else if string match -q "$extension" = ".ts"
    # Get the name of the transpiled javascript file
    set new_file (string sub -e -3 $argv[1])".js"
    
    command tsc $argv[1]    # transpile .ts file to .js file
    command node $new_file $argv[2..]   # run the .js file
    command rm $new_file    # delete the .js file to prevent clutter

  
  # match on .py file extension
  else if string match -q "$extension" = ".py"
    command python3 $argv[1..]


  # match on .java file extension
  else if string match -q "$extension" = ".java"
    set dir (dirname $argv[1])    # Get the package name
    set file (basename $argv[1])  # Get the file name
    command javac */*.java        # compile all java source files
    command java $dir/$file $argv[2..]    # Run the java file
    command rm */*.class    # Clean up the .class files


  else
    echo "Error: file type not implemented."

  end

end
