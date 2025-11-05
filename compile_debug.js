const fs = require('fs');
const { Compiler } = require('inkjs/compiler/Compiler');

const inkSource = fs.readFileSync('story_loop1.ink', 'utf8');

console.log('Compiling story_loop1.ink...');
console.log(`File is ${inkSource.length} characters long`);

const compiler = new Compiler(inkSource);

// Check for errors before compiling
if (compiler._errors && compiler._errors.length > 0) {
    console.error('\n=== COMPILATION ERRORS ===');
    compiler._errors.forEach((err, idx) => {
        console.error(`Error ${idx + 1}: ${err}`);
    });
    process.exit(1);
}

try {
    const story = compiler.Compile();

    // Check for errors after compilation
    if (compiler._errors && compiler._errors.length > 0) {
        console.error('\n=== COMPILATION ERRORS ===');
        compiler._errors.forEach((err, idx) => {
            console.error(`Error ${idx + 1}: ${err}`);
        });
        process.exit(1);
    }

    const json = story.ToJson();
    const output = `var storyContent = ${json};`;
    fs.writeFileSync('story_loop1.js', output);
    console.log('✓ Compiled successfully!');
    console.log(`✓ Output written to story_loop1.js`);
} catch (error) {
    console.error('\n=== COMPILATION FAILED ===');
    console.error(error.message);

    // Try to access error details
    if (compiler._errors) {
        console.error('\nDetailed errors:');
        compiler._errors.forEach((err, idx) => {
            console.error(`${idx + 1}. ${err}`);
        });
    }

    if (compiler._warnings) {
        console.log('\nWarnings:');
        compiler._warnings.forEach((warn, idx) => {
            console.log(`${idx + 1}. ${warn}`);
        });
    }

    process.exit(1);
}
