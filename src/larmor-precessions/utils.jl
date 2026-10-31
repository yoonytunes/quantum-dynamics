# utils.jl

using LinearAlgebra
using ITensors
using ITensorMPS

include("../common/registerITensorOps.jl")

function rotatePauli(σ, B, μ, Δt, site)

    ω = μ * B
    σ_idx = replaceinds(σ, inds(σ), (site, prime(site)))
    σ_mat = Array(σ_idx, site, prime(site))

    I2 = Matrix{ComplexF64}(I, 2, 2)
    U = cos(ω * Δt) * I2 + im * sin(ω * Δt) * σ_mat

    return ITensor(U, site, prime(site))
end

function timeEvolveOp(B, μ, Δt, ψ, sites)

    σx, σy, σz = pauliXYZ()
    # trotterize the time evolution operator exp(-j * H * t / hbar) 
    for site in sites
        ψ = apply(rotatePauli(σx, B[1], μ, Δt, site), ψ)
        ψ = apply(rotatePauli(σy, B[2], μ, Δt, site), ψ)
        ψ = apply(rotatePauli(σz, B[3], μ, Δt, site), ψ)
    end

    return ψ
end
