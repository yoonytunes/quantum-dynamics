# operators.jl

using ITensors
using ITensorMPS

function pauliXYZ()

    idx_0 = siteind("Qubit", 1)
    idx_1 = prime(idx_0)

    # build the σz matrix
    σz = ITensor(idx_0, idx_1)
    σz[1, 1] = 1
    σz[2, 2] = -1

    # build the σy matrix
    σy = ITensor(idx_0, idx_1)
    σy[1, 2] = -im
    σy[2, 1] = im

    # build the σx matrix
    σx = ITensor(idx_0, idx_1)
    σx[1, 2] = 1
    σx[2, 1] = 1

    # return all the matrices
    return σx, σy, σz

end
