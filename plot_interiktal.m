
clear all
close all
clc
load('n_o_t_interiktal.mat')
load('n_o_b_interiktal.mat')
load('pat.mat')
for pat=10
    row_alpha=[];
    row_beta=[];
    row_delta=[];
    row_theta=[];
    row_gamma=[];
    
    
    
    load(['Patient ' num2str(pat) '\interiktal\DTF\sum_channel.mat' ] ,'sum_channel_alpha','sum_channel_beta','sum_channel_delta','sum_channel_theta','sum_channel_gamma')
    load (['Patient ' num2str(pat) '\interiktal\DTF\total.mat' ] ,'data_band_alpha','data_band_beta','data_band_delta','data_band_theta','data_band_gamma')
    
    num_collect=30;
    m=86
    row_alpha=sum_channel_alpha(:,m)>num_collect;
    plot(row_alpha)
    figure;
    row_beta=sum_channel_beta(:,m)>num_collect;
    plot(row_beta)
    figure;
    row_theta=sum_channel_theta(:,m)>num_collect;
    plot(row_theta)
    figure;
    row_delta=sum_channel_delta(:,m)>num_collect;
    plot(row_delta)
    figure;
    row_gamma=sum_channel_gamma(:,m)>num_collect;
    plot(row_gamma)
    figure;
    
    
    save(['Patient ' num2str(pat) '\interiktal\DTF\row_interiktal_'  num2str(pat) '_' num2str(num_collect) '.mat' ]  ,'row_alpha','row_beta','row_delta','row_gamma','row_theta');
    
    
end

