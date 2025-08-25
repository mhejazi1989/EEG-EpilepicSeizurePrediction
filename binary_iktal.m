
clear all
close all
clc

load('p_data.mat');
load('n_o_s_d.mat')
load('n_o_t.mat')
for  pat=1:21
    ns=n_o_s_d(pat);
    
    binary_alpha=[];sum_alpha=[];sum_alpha2=[];
    binary_beta=[];sum_beta=[];sum_beta2=[];
    binary_delta=[];sum_delta=[];sum_delta2=[];
    binary_theta=[];sum_theta=[];sum_theta2=[];
    binary_gamma=[];sum_gamma=[];sum_gamma2=[];
    
    
    for ss=1:ns
        ks=n_o_t(ss,pat);
        load (['Patient ' num2str(pat) '\iktal\' num2str(ss) '\GGC\sum_total_'  num2str(ss) '.mat' ],'sum_std_alpha','sum_std_beta','sum_std_delta','sum_std_theta','sum_std_gamma')
        
        load (['Patient ' num2str(pat) '\interiktal\GGC\total.mat' ] ,'data_band_alpha','data_band_beta','data_band_delta','data_band_theta','data_band_gamma')
        for i=1:6
            for j=1:6
                
                mean_alpha(i,j)=mean(data_band_alpha{i,j}(1:6));
                mean_beta(i,j)=mean(data_band_beta{i,j}(1:6));
                mean_delta(i,j)=mean(data_band_delta{i,j}(1:6));
                mean_theta(i,j)=mean(data_band_theta{i,j}(1:6));
                mean_gamma(i,j)=mean(data_band_gamma{i,j}(1:6));
                
                std_alpha(i,j)=std(data_band_alpha{i,j}(1:6));
                std_beta(i,j)=std(data_band_beta{i,j}(1:6));
                std_delta(i,j)=std(data_band_delta{i,j}(1:6));
                std_theta(i,j)=std(data_band_theta{i,j}(1:6));
                std_gamma(i,j)=std(data_band_gamma{i,j}(1:6));
                
            end
        end
        
        for m=1:300
            for l=1:ks
                tr_alpha_pos=(mean_alpha)+(0.01*m*std_alpha);
                tr_alpha_neg =(mean_alpha )-(0.01*m*std_alpha );
                tr_beta_pos =(mean_beta )+(0.01*m*std_beta );
                tr_beta_neg =(mean_beta )-(0.01*m*std_beta );
                tr_delta_pos =(mean_delta )+(0.01*m*std_delta );
                tr_delta_neg =(mean_delta )-(0.01*m*std_delta );
                tr_theta_pos =(mean_theta )+(0.01*m*std_theta );
                tr_theta_neg =(mean_theta )-(0.01*m*std_theta );
                tr_gamma_pos =(mean_gamma )+(0.01*m*std_gamma );
                tr_gamma_neg =(mean_gamma )-(0.01*m*std_gamma );
                
                
                sum_alpha= sum_std_alpha(:,:,l);
                sum_beta=sum_std_beta(:,:,l);
                sum_delta=sum_std_delta(:,:,l);
                sum_theta=sum_std_theta(:,:,l);
                sum_gamma=sum_std_gamma(:,:,l);
                
                sum_alpha2{l}=reshape(sum_alpha,6,6);
                sum_beta2{l}=reshape(sum_beta,6,6);
                sum_delta2{l}=reshape(sum_delta,6,6);
                sum_theta2{l}=reshape(sum_theta,6,6);
                sum_gamma2{l}=reshape(sum_gamma,6,6);
                
                
                binary_alpha{l,m}=(sum_alpha2{l})>(tr_alpha_pos ) | (sum_alpha2{l} )<(tr_alpha_neg );
                
                binary_beta{l,m}=(sum_beta2{l} )>(tr_beta_pos )| (sum_beta2{l} )<(tr_beta_neg );
                
                binary_delta{l,m}=(sum_delta2{l} )>(tr_delta_pos )| (sum_delta2{l} )<(tr_delta_neg );
                
                binary_theta{l,m}=(sum_theta2{l} )>(tr_theta_pos )| (sum_theta2{l} )<(tr_theta_neg );
                
                binary_gamma{l,m}=(sum_gamma2{l} )>(tr_gamma_pos )| (sum_gamma2{l} )<(tr_gamma_neg );
                
            end
        end
        
        
        save (['Patient ' num2str(pat) '\iktal\' num2str(ss) '\GGC\binary_'  num2str(ss) '.mat' ] ,'binary_alpha','binary_beta','binary_delta','binary_theta','binary_gamma')
    end
end
