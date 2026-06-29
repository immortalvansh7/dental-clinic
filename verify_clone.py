cd "C:\Users\Vansh\Downloads\dental website\lumora-dental"
git remote -v
ls -la

# Check Python
python --version
python3 --version

# Start Python server in background
python -m http.server 8123 &

# Get PID for later cleanup
SERVER_PID=$!

# Give server a moment to start
sleep 2

# Check if we're in a proper git repo
git status

# Check for .nojekyll file
test -f .nojekyll && echo "✓ .nojekyll exists"

# List all HTML files
echo "HTML files:"
ls *.html

# Check repository structure
echo -e "\nRepository root contents:"
ls -la | grep -v lumora-dental | head -20

echo -e "\nChecking for required files..."
required_files=(".nojekyll" "index.html" "assets/css/lumora.css" "assets/js/gsap.min.js")
for file in "${required_files[@]}"; do
    if [ -f "$file" ]; then
        echo "✓ $file exists"
    else
        echo "✗ $file MISSING"
    fi
done

# Check for variant-blue directory
if [ -d "variant-blue" ]; then
    echo "✓ variant-blue/ directory exists"
else
    echo "✗ variant-blue/ directory MISSING"
fi

# Cleanup
echo "Stopping server..."
kill $SERVER_PID 2>/dev/null
