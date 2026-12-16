function Vrec = idealDac(code, ref, N)
    LSB = (ref.Vrefp - ref.Vrefn) / (2^N);
    Vrec = ref.Vrefn + code * LSB;
end