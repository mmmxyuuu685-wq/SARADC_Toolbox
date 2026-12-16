function cfg = topology(N, mode, kind, Cu, split)
    if nargin < 5
        split = [];
    end
    cfg = struct('N', N, 'mode', mode, 'kind', kind, 'Cu', Cu, 'split', split);
end