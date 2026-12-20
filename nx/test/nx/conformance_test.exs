defmodule Nx.ConformanceTest do
  use Nx.Conformance,
    backend: Nx.BinaryBackend,
    compiler: Nx.Defn.Evaluator,
    async: true,
    overrides: [
      {{{Nx, :acos, 1}, "Nx.acos(Nx.tensor([0.1, 0.5, 0.9], names: [:x], type: :f64))"},
       [ulps: 1]},
      {{{Nx, :acosh, 1}, "named tensor"}, [ulps: 1]},
      {{{Nx, :asin, 1}, "Nx.asin(Nx.tensor([0.1, 0.5, 0.9], names: [:x], type: :f64))"},
       [ulps: 1]},
      {{{Nx, :atan, 1}, "Nx.atan(Nx.tensor([0.1, 0.5, 0.9], names: [:x], type: :f64))"},
       [ulps: 1]},
      {{{Nx, :atanh, 1}, "Nx.atanh(Nx.tensor([0.1, 0.5, 0.9], names: [:x], type: :f64))"},
       [ulps: 1]},
      {{{Nx, :atanh, 1}, "Nx.atanh(Nx.tensor(0.1, type: :f64))"}, [ulps: 1]},
      {{{Nx, :erf, 1}, "Nx.erf(Nx.tensor([1, 2, 3], names: [:x], type: :f64))"}, [ulps: 1]},
      {{{Nx, :erf, 1}, "Nx.erf(Nx.tensor(1, type: :f64))"}, [ulps: 1]},
      {{{Nx, :erfc, 1}, "Nx.erfc(Nx.tensor([1, 2, 3], names: [:x], type: :f64))"}, [ulps: 1]},
      {{{Nx, :erfc, 1}, "Nx.erfc(Nx.tensor(1, type: :f64))"}, [ulps: 1]},
      {{{Nx, :sinh, 1}, "Nx.sinh(Nx.tensor([1, 2, 3], names: [:x], type: :f64))"}, [ulps: 1]},
      {{{Nx, :tan, 1}, "Nx.tan(Nx.tensor([1, 2, 3], names: [:x], type: :f64))"}, [ulps: 1]},
      {{{Nx, :tan, 1}, "Nx.tan(Nx.tensor(1, type: :f64))"}, [ulps: 1]},
      {{{Nx, :acosh, 1}, "complex values"}, [ulps: 1]}
    ]
end
