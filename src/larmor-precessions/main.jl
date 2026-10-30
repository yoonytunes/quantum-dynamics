# main.jl

using Printf
using ITensorMPS
using ITensors

# main function
function main()
        
    numQubits = 2
    sites = siteinds("Qubit", numQubits)
        
    stateArray = (1 / sqrt(2)) * [1, 0, 0, 1]
    psi_0 = MPS(stateArray, sites)


end

# define entry point
if abspath(PROGRAM_FILE) == @__FILE__
    main()
end
