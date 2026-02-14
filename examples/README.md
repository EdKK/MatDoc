# Examples - MatDoc

This directory contains example scripts demonstrating how to use MatDoc for kinetic data analysis.

## Available Examples

### example_01_basic.m
A basic example demonstrating fundamental concepts:
- Initial setup and configuration
- Data loading (synthetic data generation)
- Basic processing and filtering
- Visualization of results
- Statistical analysis
- Results export

## Converting .m to .mlx (Live Script)

The example is provided as a regular MATLAB script (.m) for version control purposes. To convert it to a MATLAB Live Script (.mlx) for better visualization and interactive use:

### Method 1: Using MATLAB GUI
1. Open `example_01_basic.m` in MATLAB
2. Go to **File → Save As**
3. Select **MATLAB Live Script (*.mlx)** as the file type
4. Save as `example_01_basic.mlx`

### Method 2: Using MATLAB Command
```matlab
matlab.internal.liveeditor.openAndConvert('example_01_basic.m', 'example_01_basic.mlx');
```

### Method 3: Using newer MATLAB versions
```matlab
% In MATLAB R2022b or newer
matlab.internal.liveeditor.openAndSave('example_01_basic.m', 'example_01_basic.mlx');
```

## Running the Examples

### In MATLAB GUI
1. Navigate to the `examples/` directory
2. Open the desired example file
3. Run sections individually (Ctrl+Enter) or the entire script (F5)

### From Command Line
```matlab
cd examples
run('example_01_basic.m')
```

## Creating Your Own Examples

When creating new examples:

1. **Structure**: Follow the structure of existing examples
2. **Documentation**: Include clear comments and section headers
3. **Self-contained**: Make examples that can run independently
4. **Small data**: Use synthetic or small datasets
5. **Output**: Save results to `../results/` directory

### Example Template

```matlab
%% Title of Your Example
% Brief description

%% Setup
clear; clc; close all;
addpath('../scripts');

%% Your code here
% ...

%% Results
fprintf('Example completed!\n');
```

## Troubleshooting

### Path Issues
If you get "function not found" errors:
```matlab
addpath('../scripts');
addpath('../scripts/utils');
```

### Output Directory Errors
If examples can't save results:
```matlab
mkdir('../results/figures');
```

### MATLAB Version Compatibility
These examples require MATLAB R2020a or newer. For older versions, some functions may need adjustments.

## Contributing Examples

Have a useful example? Contributions are welcome!

1. Create your example following the existing structure
2. Test it thoroughly
3. Add documentation
4. Submit a pull request

## Support

For issues with examples:
- Check the [main documentation](../README.md)
- Review [getting started tutorial](../docs/tutorials/getting_started.md)
- Open an [issue on GitHub](https://github.com/EdKK/MatDoc/issues)

---

**Note**: The .mlx (Live Script) format provides rich formatting and inline output visualization. While the .m format is used for version control, we recommend using .mlx for interactive work and learning.
