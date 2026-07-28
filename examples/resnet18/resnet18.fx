


def forward(self, p_conv1_weight, p_bn1_weight, p_bn1_bias, p_layer1_0_conv1_weight, p_layer1_0_bn1_weight, p_layer1_0_bn1_bias, p_layer1_0_conv2_weight, p_layer1_0_bn2_weight, p_layer1_0_bn2_bias, p_layer1_1_conv1_weight, p_layer1_1_bn1_weight, p_layer1_1_bn1_bias, p_layer1_1_conv2_weight, p_layer1_1_bn2_weight, p_layer1_1_bn2_bias, p_layer2_0_conv1_weight, p_layer2_0_bn1_weight, p_layer2_0_bn1_bias, p_layer2_0_conv2_weight, p_layer2_0_bn2_weight, p_layer2_0_bn2_bias, p_layer2_0_downsample_0_weight, p_layer2_0_downsample_1_weight, p_layer2_0_downsample_1_bias, p_layer2_1_conv1_weight, p_layer2_1_bn1_weight, p_layer2_1_bn1_bias, p_layer2_1_conv2_weight, p_layer2_1_bn2_weight, p_layer2_1_bn2_bias, p_layer3_0_conv1_weight, p_layer3_0_bn1_weight, p_layer3_0_bn1_bias, p_layer3_0_conv2_weight, p_layer3_0_bn2_weight, p_layer3_0_bn2_bias, p_layer3_0_downsample_0_weight, p_layer3_0_downsample_1_weight, p_layer3_0_downsample_1_bias, p_layer3_1_conv1_weight, p_layer3_1_bn1_weight, p_layer3_1_bn1_bias, p_layer3_1_conv2_weight, p_layer3_1_bn2_weight, p_layer3_1_bn2_bias, p_layer4_0_conv1_weight, p_layer4_0_bn1_weight, p_layer4_0_bn1_bias, p_layer4_0_conv2_weight, p_layer4_0_bn2_weight, p_layer4_0_bn2_bias, p_layer4_0_downsample_0_weight, p_layer4_0_downsample_1_weight, p_layer4_0_downsample_1_bias, p_layer4_1_conv1_weight, p_layer4_1_bn1_weight, p_layer4_1_bn1_bias, p_layer4_1_conv2_weight, p_layer4_1_bn2_weight, p_layer4_1_bn2_bias, p_fc_weight, p_fc_bias, b_bn1_running_mean, b_bn1_running_var, b_layer1_0_bn1_running_mean, b_layer1_0_bn1_running_var, b_layer1_0_bn2_running_mean, b_layer1_0_bn2_running_var, b_layer1_1_bn1_running_mean, b_layer1_1_bn1_running_var, b_layer1_1_bn2_running_mean, b_layer1_1_bn2_running_var, b_layer2_0_bn1_running_mean, b_layer2_0_bn1_running_var, b_layer2_0_bn2_running_mean, b_layer2_0_bn2_running_var, b_layer2_0_downsample_1_running_mean, b_layer2_0_downsample_1_running_var, b_layer2_1_bn1_running_mean, b_layer2_1_bn1_running_var, b_layer2_1_bn2_running_mean, b_layer2_1_bn2_running_var, b_layer3_0_bn1_running_mean, b_layer3_0_bn1_running_var, b_layer3_0_bn2_running_mean, b_layer3_0_bn2_running_var, b_layer3_0_downsample_1_running_mean, b_layer3_0_downsample_1_running_var, b_layer3_1_bn1_running_mean, b_layer3_1_bn1_running_var, b_layer3_1_bn2_running_mean, b_layer3_1_bn2_running_var, b_layer4_0_bn1_running_mean, b_layer4_0_bn1_running_var, b_layer4_0_bn2_running_mean, b_layer4_0_bn2_running_var, b_layer4_0_downsample_1_running_mean, b_layer4_0_downsample_1_running_var, b_layer4_1_bn1_running_mean, b_layer4_1_bn1_running_var, b_layer4_1_bn2_running_mean, b_layer4_1_bn2_running_var, x):
    conv2d = torch.ops.aten.conv2d.default(x, p_conv1_weight, None, [2, 2], [3, 3]);  x = p_conv1_weight = None
    _native_batch_norm_legit_no_training = torch.ops.aten._native_batch_norm_legit_no_training.default(conv2d, p_bn1_weight, p_bn1_bias, b_bn1_running_mean, b_bn1_running_var, 0.1, 1e-05);  conv2d = p_bn1_weight = p_bn1_bias = b_bn1_running_mean = b_bn1_running_var = None
    getitem = _native_batch_norm_legit_no_training[0];  _native_batch_norm_legit_no_training = None
    relu = torch.ops.aten.relu.default(getitem);  getitem = None
    max_pool2d = torch.ops.aten.max_pool2d.default(relu, [3, 3], [2, 2], [1, 1]);  relu = None
    conv2d_1 = torch.ops.aten.conv2d.default(max_pool2d, p_layer1_0_conv1_weight, None, [1, 1], [1, 1]);  p_layer1_0_conv1_weight = None
    _native_batch_norm_legit_no_training_1 = torch.ops.aten._native_batch_norm_legit_no_training.default(conv2d_1, p_layer1_0_bn1_weight, p_layer1_0_bn1_bias, b_layer1_0_bn1_running_mean, b_layer1_0_bn1_running_var, 0.1, 1e-05);  conv2d_1 = p_layer1_0_bn1_weight = p_layer1_0_bn1_bias = b_layer1_0_bn1_running_mean = b_layer1_0_bn1_running_var = None
    getitem_3 = _native_batch_norm_legit_no_training_1[0];  _native_batch_norm_legit_no_training_1 = None
    relu_1 = torch.ops.aten.relu.default(getitem_3);  getitem_3 = None
    conv2d_2 = torch.ops.aten.conv2d.default(relu_1, p_layer1_0_conv2_weight, None, [1, 1], [1, 1]);  relu_1 = p_layer1_0_conv2_weight = None
    _native_batch_norm_legit_no_training_2 = torch.ops.aten._native_batch_norm_legit_no_training.default(conv2d_2, p_layer1_0_bn2_weight, p_layer1_0_bn2_bias, b_layer1_0_bn2_running_mean, b_layer1_0_bn2_running_var, 0.1, 1e-05);  conv2d_2 = p_layer1_0_bn2_weight = p_layer1_0_bn2_bias = b_layer1_0_bn2_running_mean = b_layer1_0_bn2_running_var = None
    getitem_6 = _native_batch_norm_legit_no_training_2[0];  _native_batch_norm_legit_no_training_2 = None
    add = torch.ops.aten.add.Tensor(getitem_6, max_pool2d);  getitem_6 = max_pool2d = None
    relu_2 = torch.ops.aten.relu.default(add);  add = None
    conv2d_3 = torch.ops.aten.conv2d.default(relu_2, p_layer1_1_conv1_weight, None, [1, 1], [1, 1]);  p_layer1_1_conv1_weight = None
    _native_batch_norm_legit_no_training_3 = torch.ops.aten._native_batch_norm_legit_no_training.default(conv2d_3, p_layer1_1_bn1_weight, p_layer1_1_bn1_bias, b_layer1_1_bn1_running_mean, b_layer1_1_bn1_running_var, 0.1, 1e-05);  conv2d_3 = p_layer1_1_bn1_weight = p_layer1_1_bn1_bias = b_layer1_1_bn1_running_mean = b_layer1_1_bn1_running_var = None
    getitem_9 = _native_batch_norm_legit_no_training_3[0];  _native_batch_norm_legit_no_training_3 = None
    relu_3 = torch.ops.aten.relu.default(getitem_9);  getitem_9 = None
    conv2d_4 = torch.ops.aten.conv2d.default(relu_3, p_layer1_1_conv2_weight, None, [1, 1], [1, 1]);  relu_3 = p_layer1_1_conv2_weight = None
    _native_batch_norm_legit_no_training_4 = torch.ops.aten._native_batch_norm_legit_no_training.default(conv2d_4, p_layer1_1_bn2_weight, p_layer1_1_bn2_bias, b_layer1_1_bn2_running_mean, b_layer1_1_bn2_running_var, 0.1, 1e-05);  conv2d_4 = p_layer1_1_bn2_weight = p_layer1_1_bn2_bias = b_layer1_1_bn2_running_mean = b_layer1_1_bn2_running_var = None
    getitem_12 = _native_batch_norm_legit_no_training_4[0];  _native_batch_norm_legit_no_training_4 = None
    add_1 = torch.ops.aten.add.Tensor(getitem_12, relu_2);  getitem_12 = relu_2 = None
    relu_4 = torch.ops.aten.relu.default(add_1);  add_1 = None
    conv2d_5 = torch.ops.aten.conv2d.default(relu_4, p_layer2_0_conv1_weight, None, [2, 2], [1, 1]);  p_layer2_0_conv1_weight = None
    _native_batch_norm_legit_no_training_5 = torch.ops.aten._native_batch_norm_legit_no_training.default(conv2d_5, p_layer2_0_bn1_weight, p_layer2_0_bn1_bias, b_layer2_0_bn1_running_mean, b_layer2_0_bn1_running_var, 0.1, 1e-05);  conv2d_5 = p_layer2_0_bn1_weight = p_layer2_0_bn1_bias = b_layer2_0_bn1_running_mean = b_layer2_0_bn1_running_var = None
    getitem_15 = _native_batch_norm_legit_no_training_5[0];  _native_batch_norm_legit_no_training_5 = None
    relu_5 = torch.ops.aten.relu.default(getitem_15);  getitem_15 = None
    conv2d_6 = torch.ops.aten.conv2d.default(relu_5, p_layer2_0_conv2_weight, None, [1, 1], [1, 1]);  relu_5 = p_layer2_0_conv2_weight = None
    _native_batch_norm_legit_no_training_6 = torch.ops.aten._native_batch_norm_legit_no_training.default(conv2d_6, p_layer2_0_bn2_weight, p_layer2_0_bn2_bias, b_layer2_0_bn2_running_mean, b_layer2_0_bn2_running_var, 0.1, 1e-05);  conv2d_6 = p_layer2_0_bn2_weight = p_layer2_0_bn2_bias = b_layer2_0_bn2_running_mean = b_layer2_0_bn2_running_var = None
    getitem_18 = _native_batch_norm_legit_no_training_6[0];  _native_batch_norm_legit_no_training_6 = None
    conv2d_7 = torch.ops.aten.conv2d.default(relu_4, p_layer2_0_downsample_0_weight, None, [2, 2]);  relu_4 = p_layer2_0_downsample_0_weight = None
    _native_batch_norm_legit_no_training_7 = torch.ops.aten._native_batch_norm_legit_no_training.default(conv2d_7, p_layer2_0_downsample_1_weight, p_layer2_0_downsample_1_bias, b_layer2_0_downsample_1_running_mean, b_layer2_0_downsample_1_running_var, 0.1, 1e-05);  conv2d_7 = p_layer2_0_downsample_1_weight = p_layer2_0_downsample_1_bias = b_layer2_0_downsample_1_running_mean = b_layer2_0_downsample_1_running_var = None
    getitem_21 = _native_batch_norm_legit_no_training_7[0];  _native_batch_norm_legit_no_training_7 = None
    add_2 = torch.ops.aten.add.Tensor(getitem_18, getitem_21);  getitem_18 = getitem_21 = None
    relu_6 = torch.ops.aten.relu.default(add_2);  add_2 = None
    conv2d_8 = torch.ops.aten.conv2d.default(relu_6, p_layer2_1_conv1_weight, None, [1, 1], [1, 1]);  p_layer2_1_conv1_weight = None
    _native_batch_norm_legit_no_training_8 = torch.ops.aten._native_batch_norm_legit_no_training.default(conv2d_8, p_layer2_1_bn1_weight, p_layer2_1_bn1_bias, b_layer2_1_bn1_running_mean, b_layer2_1_bn1_running_var, 0.1, 1e-05);  conv2d_8 = p_layer2_1_bn1_weight = p_layer2_1_bn1_bias = b_layer2_1_bn1_running_mean = b_layer2_1_bn1_running_var = None
    getitem_24 = _native_batch_norm_legit_no_training_8[0];  _native_batch_norm_legit_no_training_8 = None
    relu_7 = torch.ops.aten.relu.default(getitem_24);  getitem_24 = None
    conv2d_9 = torch.ops.aten.conv2d.default(relu_7, p_layer2_1_conv2_weight, None, [1, 1], [1, 1]);  relu_7 = p_layer2_1_conv2_weight = None
    _native_batch_norm_legit_no_training_9 = torch.ops.aten._native_batch_norm_legit_no_training.default(conv2d_9, p_layer2_1_bn2_weight, p_layer2_1_bn2_bias, b_layer2_1_bn2_running_mean, b_layer2_1_bn2_running_var, 0.1, 1e-05);  conv2d_9 = p_layer2_1_bn2_weight = p_layer2_1_bn2_bias = b_layer2_1_bn2_running_mean = b_layer2_1_bn2_running_var = None
    getitem_27 = _native_batch_norm_legit_no_training_9[0];  _native_batch_norm_legit_no_training_9 = None
    add_3 = torch.ops.aten.add.Tensor(getitem_27, relu_6);  getitem_27 = relu_6 = None
    relu_8 = torch.ops.aten.relu.default(add_3);  add_3 = None
    conv2d_10 = torch.ops.aten.conv2d.default(relu_8, p_layer3_0_conv1_weight, None, [2, 2], [1, 1]);  p_layer3_0_conv1_weight = None
    _native_batch_norm_legit_no_training_10 = torch.ops.aten._native_batch_norm_legit_no_training.default(conv2d_10, p_layer3_0_bn1_weight, p_layer3_0_bn1_bias, b_layer3_0_bn1_running_mean, b_layer3_0_bn1_running_var, 0.1, 1e-05);  conv2d_10 = p_layer3_0_bn1_weight = p_layer3_0_bn1_bias = b_layer3_0_bn1_running_mean = b_layer3_0_bn1_running_var = None
    getitem_30 = _native_batch_norm_legit_no_training_10[0];  _native_batch_norm_legit_no_training_10 = None
    relu_9 = torch.ops.aten.relu.default(getitem_30);  getitem_30 = None
    conv2d_11 = torch.ops.aten.conv2d.default(relu_9, p_layer3_0_conv2_weight, None, [1, 1], [1, 1]);  relu_9 = p_layer3_0_conv2_weight = None
    _native_batch_norm_legit_no_training_11 = torch.ops.aten._native_batch_norm_legit_no_training.default(conv2d_11, p_layer3_0_bn2_weight, p_layer3_0_bn2_bias, b_layer3_0_bn2_running_mean, b_layer3_0_bn2_running_var, 0.1, 1e-05);  conv2d_11 = p_layer3_0_bn2_weight = p_layer3_0_bn2_bias = b_layer3_0_bn2_running_mean = b_layer3_0_bn2_running_var = None
    getitem_33 = _native_batch_norm_legit_no_training_11[0];  _native_batch_norm_legit_no_training_11 = None
    conv2d_12 = torch.ops.aten.conv2d.default(relu_8, p_layer3_0_downsample_0_weight, None, [2, 2]);  relu_8 = p_layer3_0_downsample_0_weight = None
    _native_batch_norm_legit_no_training_12 = torch.ops.aten._native_batch_norm_legit_no_training.default(conv2d_12, p_layer3_0_downsample_1_weight, p_layer3_0_downsample_1_bias, b_layer3_0_downsample_1_running_mean, b_layer3_0_downsample_1_running_var, 0.1, 1e-05);  conv2d_12 = p_layer3_0_downsample_1_weight = p_layer3_0_downsample_1_bias = b_layer3_0_downsample_1_running_mean = b_layer3_0_downsample_1_running_var = None
    getitem_36 = _native_batch_norm_legit_no_training_12[0];  _native_batch_norm_legit_no_training_12 = None
    add_4 = torch.ops.aten.add.Tensor(getitem_33, getitem_36);  getitem_33 = getitem_36 = None
    relu_10 = torch.ops.aten.relu.default(add_4);  add_4 = None
    conv2d_13 = torch.ops.aten.conv2d.default(relu_10, p_layer3_1_conv1_weight, None, [1, 1], [1, 1]);  p_layer3_1_conv1_weight = None
    _native_batch_norm_legit_no_training_13 = torch.ops.aten._native_batch_norm_legit_no_training.default(conv2d_13, p_layer3_1_bn1_weight, p_layer3_1_bn1_bias, b_layer3_1_bn1_running_mean, b_layer3_1_bn1_running_var, 0.1, 1e-05);  conv2d_13 = p_layer3_1_bn1_weight = p_layer3_1_bn1_bias = b_layer3_1_bn1_running_mean = b_layer3_1_bn1_running_var = None
    getitem_39 = _native_batch_norm_legit_no_training_13[0];  _native_batch_norm_legit_no_training_13 = None
    relu_11 = torch.ops.aten.relu.default(getitem_39);  getitem_39 = None
    conv2d_14 = torch.ops.aten.conv2d.default(relu_11, p_layer3_1_conv2_weight, None, [1, 1], [1, 1]);  relu_11 = p_layer3_1_conv2_weight = None
    _native_batch_norm_legit_no_training_14 = torch.ops.aten._native_batch_norm_legit_no_training.default(conv2d_14, p_layer3_1_bn2_weight, p_layer3_1_bn2_bias, b_layer3_1_bn2_running_mean, b_layer3_1_bn2_running_var, 0.1, 1e-05);  conv2d_14 = p_layer3_1_bn2_weight = p_layer3_1_bn2_bias = b_layer3_1_bn2_running_mean = b_layer3_1_bn2_running_var = None
    getitem_42 = _native_batch_norm_legit_no_training_14[0];  _native_batch_norm_legit_no_training_14 = None
    add_5 = torch.ops.aten.add.Tensor(getitem_42, relu_10);  getitem_42 = relu_10 = None
    relu_12 = torch.ops.aten.relu.default(add_5);  add_5 = None
    conv2d_15 = torch.ops.aten.conv2d.default(relu_12, p_layer4_0_conv1_weight, None, [2, 2], [1, 1]);  p_layer4_0_conv1_weight = None
    _native_batch_norm_legit_no_training_15 = torch.ops.aten._native_batch_norm_legit_no_training.default(conv2d_15, p_layer4_0_bn1_weight, p_layer4_0_bn1_bias, b_layer4_0_bn1_running_mean, b_layer4_0_bn1_running_var, 0.1, 1e-05);  conv2d_15 = p_layer4_0_bn1_weight = p_layer4_0_bn1_bias = b_layer4_0_bn1_running_mean = b_layer4_0_bn1_running_var = None
    getitem_45 = _native_batch_norm_legit_no_training_15[0];  _native_batch_norm_legit_no_training_15 = None
    relu_13 = torch.ops.aten.relu.default(getitem_45);  getitem_45 = None
    conv2d_16 = torch.ops.aten.conv2d.default(relu_13, p_layer4_0_conv2_weight, None, [1, 1], [1, 1]);  relu_13 = p_layer4_0_conv2_weight = None
    _native_batch_norm_legit_no_training_16 = torch.ops.aten._native_batch_norm_legit_no_training.default(conv2d_16, p_layer4_0_bn2_weight, p_layer4_0_bn2_bias, b_layer4_0_bn2_running_mean, b_layer4_0_bn2_running_var, 0.1, 1e-05);  conv2d_16 = p_layer4_0_bn2_weight = p_layer4_0_bn2_bias = b_layer4_0_bn2_running_mean = b_layer4_0_bn2_running_var = None
    getitem_48 = _native_batch_norm_legit_no_training_16[0];  _native_batch_norm_legit_no_training_16 = None
    conv2d_17 = torch.ops.aten.conv2d.default(relu_12, p_layer4_0_downsample_0_weight, None, [2, 2]);  relu_12 = p_layer4_0_downsample_0_weight = None
    _native_batch_norm_legit_no_training_17 = torch.ops.aten._native_batch_norm_legit_no_training.default(conv2d_17, p_layer4_0_downsample_1_weight, p_layer4_0_downsample_1_bias, b_layer4_0_downsample_1_running_mean, b_layer4_0_downsample_1_running_var, 0.1, 1e-05);  conv2d_17 = p_layer4_0_downsample_1_weight = p_layer4_0_downsample_1_bias = b_layer4_0_downsample_1_running_mean = b_layer4_0_downsample_1_running_var = None
    getitem_51 = _native_batch_norm_legit_no_training_17[0];  _native_batch_norm_legit_no_training_17 = None
    add_6 = torch.ops.aten.add.Tensor(getitem_48, getitem_51);  getitem_48 = getitem_51 = None
    relu_14 = torch.ops.aten.relu.default(add_6);  add_6 = None
    conv2d_18 = torch.ops.aten.conv2d.default(relu_14, p_layer4_1_conv1_weight, None, [1, 1], [1, 1]);  p_layer4_1_conv1_weight = None
    _native_batch_norm_legit_no_training_18 = torch.ops.aten._native_batch_norm_legit_no_training.default(conv2d_18, p_layer4_1_bn1_weight, p_layer4_1_bn1_bias, b_layer4_1_bn1_running_mean, b_layer4_1_bn1_running_var, 0.1, 1e-05);  conv2d_18 = p_layer4_1_bn1_weight = p_layer4_1_bn1_bias = b_layer4_1_bn1_running_mean = b_layer4_1_bn1_running_var = None
    getitem_54 = _native_batch_norm_legit_no_training_18[0];  _native_batch_norm_legit_no_training_18 = None
    relu_15 = torch.ops.aten.relu.default(getitem_54);  getitem_54 = None
    conv2d_19 = torch.ops.aten.conv2d.default(relu_15, p_layer4_1_conv2_weight, None, [1, 1], [1, 1]);  relu_15 = p_layer4_1_conv2_weight = None
    _native_batch_norm_legit_no_training_19 = torch.ops.aten._native_batch_norm_legit_no_training.default(conv2d_19, p_layer4_1_bn2_weight, p_layer4_1_bn2_bias, b_layer4_1_bn2_running_mean, b_layer4_1_bn2_running_var, 0.1, 1e-05);  conv2d_19 = p_layer4_1_bn2_weight = p_layer4_1_bn2_bias = b_layer4_1_bn2_running_mean = b_layer4_1_bn2_running_var = None
    getitem_57 = _native_batch_norm_legit_no_training_19[0];  _native_batch_norm_legit_no_training_19 = None
    add_7 = torch.ops.aten.add.Tensor(getitem_57, relu_14);  getitem_57 = relu_14 = None
    relu_16 = torch.ops.aten.relu.default(add_7);  add_7 = None
    adaptive_avg_pool2d = torch.ops.aten.adaptive_avg_pool2d.default(relu_16, [1, 1]);  relu_16 = None
    view = torch.ops.aten.view.default(adaptive_avg_pool2d, [1, 512]);  adaptive_avg_pool2d = None
    linear = torch.ops.aten.linear.default(view, p_fc_weight, p_fc_bias);  view = p_fc_weight = p_fc_bias = None
    return (linear,)
