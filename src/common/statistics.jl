# statistics.jl

using ITensors
using ITensorMPS

function computeEnergy(H, ψ)
        
    return real(inner(ψ', H, ψ)) / inner(ψ',ψ)
end

function computeProb(ψ_l, ψ_r)

    return abs2(inner(ψ_l', ψ_r))
end

