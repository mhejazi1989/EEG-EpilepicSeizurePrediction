clear all
close all
clc
% number of time
load('n_o_t_interiktal.mat')
%  number of 10 mins
load('n_o_b_interiktal.mat')
load('pat.mat')
for pat=1:21
    
    mean_alpha=[]; std_alpha=[]; tr_alpha_pos=[];tr_alpha_neg=[];binary_alpha=[];
    mean_beta=[];std_beta=[]; tr_beta_pos=[];tr_beta_neg=[];binary_beta=[];
    mean_delta=[];std_delta=[]; tr_delta_pos=[]; tr_delta_neg=[];binary_delta=[];
    mean_theta=[]; std_theta=[]; tr_theta_pos=[]; tr_theta_neg=[];binary_theta=[];
    mean_gamma=[];std_gamma=[];tr_gamma_pos=[];tr_gamma_neg=[];binary_alphagamma=[];
    
    load (['Patient ' num2str(pat) '\interiktal\GGC\total.mat' ] ,'data_band_alpha','data_band_beta','data_band_delta','data_band_theta','data_band_gamma')
  
    %mean & std of the first hour of 24 hours signal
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
    
    %__________________________________________________________________
    %transfer cells to othes shapes
    for m= 1:length(data_band_alpha{1,1})
        temp=[];
        temp1=[];
        temp2=[];
        temp3=[];
        temp4=[];
        for i=1:6
            for j=1:6
                temp(i,j)=data_band_alpha{i,j}(m);
                temp1(i,j)=data_band_beta{i,j}(m);
                temp2(i,j)=data_band_delta{i,j}(m);
                temp3(i,j)=data_band_theta{i,j}(m);
                temp4(i,j)=data_band_gamma{i,j}(m);
            end
        end
        data_band_alpha2{m}=temp;
        data_band_beta2{m}=temp1;
        data_band_delta2{m}=temp2;
        data_band_theta2{m}=temp3;
        data_band_gamma2{m}=temp4;
    end
    %__________________________________________________________________
    %thresholds according to mean % std matrices of the first hour
    for m=1:300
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
        %__________________________________________________________________
        
        %binary matrices
        for l=1:length(data_band_alpha{i,j})
            binary_alpha{l,m}=(data_band_alpha2{l})>(tr_alpha_pos )| (data_band_alpha2{l} )<(tr_alpha_neg );
            
            binary_beta{l,m}=(data_band_beta2{l} )>(tr_beta_pos )| (data_band_beta2{l} )<(tr_beta_neg );
            
            binary_delta{l,m}=(data_band_delta2{l} )>(tr_delta_pos )| (data_band_delta2{l} )<(tr_delta_neg );
            
            binary_theta{l,m}=(data_band_theta2{l} )>(tr_theta_pos )| (data_band_theta2{l} )<(tr_theta_neg );
            
            binary_gamma{l,m}=(data_band_gamma2{l} )>(tr_gamma_pos )| (data_band_gamma2{l} )<(tr_gamma_neg );
            
            
        end
    end
    
    
    save (['Patient ' num2str(pat) '\interiktal\GGC\threshold.mat' ] ,'tr_alpha_pos','tr_alpha_neg','tr_beta_pos','tr_beta_neg','tr_delta_pos','tr_delta_neg','tr_theta_pos','tr_theta_neg','tr_gamma_pos','tr_gamma_neg')
    
    save (['Patient ' num2str(pat) '\interiktal\GGC\binary.mat' ] ,'binary_alpha','binary_beta','binary_delta','binary_theta','binary_gamma')
    
end

