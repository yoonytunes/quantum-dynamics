# registerITensorOps.jl

using ITensors
using ITensorMPS

ITensors.op(::OpName"σx", ::SiteType"Qubit") = [0 1; 1 0]

ITensors.op(::OpName"σy", ::SiteType"Qubit") = [
    0 -im; im  0
]

ITensors.op(::OpName"σz", ::SiteType"Qubit") = [
    1  0; 0 -1
]

