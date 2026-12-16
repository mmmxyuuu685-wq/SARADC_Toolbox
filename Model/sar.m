function [code,Vdac] = sar(adc, x, ref)
    N = adc.cfg.N;
    Vrefp = ref.Vrefp;
    Vrefn = ref.Vrefn;
    Vspan = Vrefp - Vrefn;
    tol = N * eps(Vspan);
    code = zeros(size(x));
    Vdac = zeros(numel(x), N+2);
    for k = 1:numel(x)
        bits = zeros(1, N);
        Vdac(k, 2) = Vrefn - x(k);
        for i = 1:N
            bits(i) = 1;
            Vdac(k, i+2) = Vdac(k, 2) + Vspan * sum(bits .* adc.C(1:N)) / adc.CT;
            if Vdac(k, i+2) > 0+tol
                bits(i) = 0;
            end
        end
        code(k) = sum(bits .* 2.^(N-1:-1:0));
    end
end