



clear all
close all
clc

load('p_data.mat');
load('n_o_s_d.mat')
load('n_o_t.mat')
for pat=10
    ns=n_o_s_d(pat);
    row_alpha=[];
    row_beta=[];
    row_delta=[];
    row_theta=[];
    row_gamma=[];
    
    
    
    for ss=5
        ks=n_o_t(ss,pat);
        
        load (['Patient ' num2str(pat) '\iktal\' num2str(ss) '\DTF\sum_channel_'  num2str(ss) '.mat' ] ,'sum_channel_alpha','sum_channel_beta','sum_channel_delta','sum_channel_theta','sum_channel_gamma')
        load (['Patient ' num2str(pat) '\iktal\' num2str(ss) '\DTF\sum_total_'  num2str(ss) '.mat' ],'sum_std_alpha','sum_std_beta','sum_std_delta','sum_std_theta','sum_std_gamma')
        
        num_collect=30;
        m=86
        row_alpha=sum_channel_alpha(:,m)>num_collect;

        
       
        hold on;
        row_beta=sum_channel_beta(:,m)>num_collect;

        
        
       hold on;
        row_theta=sum_channel_theta(:,m)>num_collect;

        
        hold on;
        row_delta=sum_channel_delta(:,m)>num_collect;

        
        hold on;
        row_gamma=sum_channel_gamma(:,m)>num_collect;

        
        hold off;
        %
        
    end
    save(['Patient ' num2str(pat) '\iktal\DTF\row_iktal_'  num2str(pat) '_' num2str(num_collect) '.mat' ]  ,'row_alpha','row_beta','row_delta','row_gamma','row_theta');
    
end
