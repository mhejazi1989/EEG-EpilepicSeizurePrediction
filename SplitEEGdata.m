clc
clear all
close all


time_se1{1}=[ 91100 73382 82010 349009  ];

time_se1{2}=[ 819373 252098 767172 ];

time_se1{3}=[ 620181 71548 347776 891989 51836 ];

time_se1{4}=[ 28433 888625 315701 67725 94650 ];

time_se1{5}=[ 913926 81193 533766 845197 882483 ];

time_se1{6}=[ 737530 757466 251198   ];

time_se1{7}=[ 259531 88314 ];

time_se1{8}=[ 96306 527074  ];

time_se1{9}=[ 40292 472934 141193 10123 350035 ];

time_se1{10}=[ 164801 395520 610334 441404 274851 ];

time_se1{11}=[ 48341 521261 765513 181491  ];

time_se1{12}=[ 1073 70037 836930 386871  ];

time_se1{13}=[ 162773 187919  ];

time_se1{14}=[ 310381 580911 814965 512791  ];

time_se1{15}=[ 866654 80395 487857 531343  ];

time_se1{16}=[ 332546 404066 219083 384233 71998 ];

time_se1{17}=[ 744414 758242 862385 427637 889594 ];

time_se1{18}=[ 182652 611934 160201 70065 543872 ];

time_se1{19}=[ 9041 814983 302143 808913  ];

time_se1{20}=[ 776642 678457 591556 549385 636418 ];

time_se1{21}=[ 859283 558507 888273 679287 388661 ];

formatSpec='%04d';
load('p_data.mat');

for pat=[16 17 19]
    
    ns=n_o_s_d(pat);
    
    for ss=1:ns
        tt=time_se1{pat};
        nn=tt(ss);
        dd1=[];
        dd2=[];
        for ch=1:6
            aaa=load (['patient ' num2str(pat) '\iktal\' s_d{pat,ss} '_' num2str(ss_d(ss,pat),formatSpec) '_' num2str(ch) '.asc']);
            dd2=[dd2,aaa];
            ii=length(dd2);
            ff=ii-nn;
            if(exist(['patient ' num2str(pat) '\iktal\' s_d{pat,ss} '_' num2str(ss_d(ss,pat)-1,formatSpec) '_' num2str(ch) '.asc'],'file'))
                aaa=load (['patient ' num2str(pat) '\iktal\' s_d{pat,ss} '_' num2str(ss_d(ss,pat)-1,formatSpec) '_' num2str(ch) '.asc']);
                dd1=[dd1,aaa];
                
            end
            
        end
        ss
        
        
        data=[dd1;dd2];
        data=data(1:end-60*256-ff,:);
        jj=floor(length(data)/(10*60*256));
        kk=jj*256*60*10;
        
        data=data(end-kk+1:end,:);
        for zz=1:jj
           data2=data((zz-1)*256*60*10+1:(zz)*256*60*10,:);
          
            save (['patient ' num2str(pat) '\iktal\' num2str(ss) '\' num2str(ss) '-' num2str(zz) '\' num2str(ss) '_' num2str(zz)],'data2');
        end
       
    end
    
end