clear;
clc;
covariance_path=['D:\First_Project\New_241127\Original_data\Total\Covariance.mat'];
cognition_path=['D:\First_Project\New_241127\Original_data\Total\Cognition.mat'];
covariance=importdata(covariance_path);
temp_cognition=importdata(cognition_path);
% make site & covariance
temp_site=covariance(:,1);
temp_list=zeros(size(temp_site,1),max(temp_site));
for i=1:size(temp_site,1)
    temp_list(i,temp_site(i,1))=1;
end
temp_list=temp_list(:,1:(max(temp_site)-1));
covariance=[covariance(:,2:4),temp_list];
% test
temp=sum(covariance);
if sum(temp==0)>0
    print('ERROR');
end
% adjust covariance
temp=temp_cognition;
temp_result=zeros(size(temp));
for i=1:size(temp,2)
    x=temp(:,i);
    X=covariance;
    model=fitlm(X,x);
    coefficients=model.Coefficients.Estimate;
    intercept=coefficients(1);
    y_coeff=coefficients(2:end);
    x_new=x-X*y_coeff-intercept;
    temp_result(:,i)=x_new;
end
Cog7=zscore(temp_result);
% g-factor
[pc,sco,lat]=princomp(Cog7);
contribution=sum(lat(1:1))/sum(lat);
disp(contribution);
pc_reduce=pc(:,1);
cog_pca_temp=Cog7*pc_reduce;
g=zscore(cog_pca_temp);
Cognition=[Cog7,g];
save_path=['D:\First_Project\New_241127\Make_input_data\First_step\Cognition_output\Cognition.mat'];
save(save_path,'Cognition');
