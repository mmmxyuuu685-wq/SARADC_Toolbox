function adc = cdac(cfg)
    N = cfg.N;
    Cu = cfg.Cu;
    w = [2.^(N-1:-1:0), 1];
    adc = struct('cfg', cfg, 'C', Cu * w, 'CT',Cu * sum(w));
end