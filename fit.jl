using LensFactory
using JLD2
using GLMakie

model = LensModel.read_input("input.yaml")

time_start = time()
LensModel.fit_model(model;save = true,file_name = "AS1063.jld2")
time_end = time()

println("Total time taken: $(time_end - time_start) seconds")
