# main.jl

using Printf
using ITensorMPS
using ITensors
using LinearAlgebra

include("../common/registerITensorOps.jl")
include("../common/statistics.jl")
include("../common/operators.jl")
include("utils.jl")

# main function
function main()
        
    numQubits = 2
    sites = siteinds("Qubit", numQubits)        
    
    # define basis
    basisArray_00 = [1, 0, 0, 0]
    basisArray_01 = [0, 1, 0, 0]
    basisArray_10 = [0, 0, 1, 0]
    basisArray_11 = [0, 0, 0, 1]
    
    eigenbasis = []    
    push!(eigenbasis, MPS(basisArray_00, sites))
    push!(eigenbasis, MPS(basisArray_01, sites))
    push!(eigenbasis, MPS(basisArray_10, sites))
    push!(eigenbasis, MPS(basisArray_11, sites))

    stateArray = (1 / 2) * [1, 1, 1, 1]
    ψ_0 = MPS(stateArray, sites)

    σx, σy, σz = pauliXYZ()

    # TODO: define magnetic field parameters
    B = [0, 1, 0] # [Bx, By, Bz]
    μ = -1

    # construct the Hamiltonian from pauli
    op = OpSum()    

    for i in 1:numQubits
        
        op += -μ * B[1], "σx", i 
        op += -μ * B[2], "σy", i
        op += -μ * B[3], "σz", i

    end
   
    H = MPO(op, sites)

    # set initial state
    ψ_t = ψ_0
    timescale = 0.01    
    numSteps = 100    
    
    globalProbArray = zeros(length(eigenbasis), numSteps)
        

    for step in 1:numSteps
        
        dt = step * timescale

        ψ_t = timeEvolveOp(B, μ, dt, ψ_t, sites)
        E = computeEnergy(H, ψ_t)

        for (i, basis) in enumerate(eigenbasis)
            prob = computeProb(basis, ψ_t)
            globalProbArray[i, step] = prob
        end      
        
    end

    println(globalProbArray)
end

# define entry point
if abspath(PROGRAM_FILE) == @__FILE__
    main()
end
