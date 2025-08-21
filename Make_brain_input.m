clear;
clc;
% region
Arealist_path=['D:\First_Project\New_241127\Original_data\Total\Arealist.mat'];
Arealist=importdata(Arealist_path);
Cthlist_path=['D:\First_Project\New_241127\Original_data\Total\Cthlist.mat'];
Cthlist=importdata(Cthlist_path);
FAlist_path=['D:\First_Project\New_241127\Original_data\Total\FAlist.mat'];
FAlist=importdata(FAlist_path);
HNDlist_path=['D:\First_Project\New_241127\Original_data\Total\HNDlist.mat'];
HNDlist=importdata(HNDlist_path);
HNIlist_path=['D:\First_Project\New_241127\Original_data\Total\HNIlist.mat'];
HNIlist=importdata(HNIlist_path);
HNTlist_path=['D:\First_Project\New_241127\Original_data\Total\HNTlist.mat'];
HNTlist=importdata(HNTlist_path);
LDlist_path=['D:\First_Project\New_241127\Original_data\Total\LDlist.mat'];
LDlist=importdata(LDlist_path);
MDlist_path=['D:\First_Project\New_241127\Original_data\Total\MDlist.mat'];
MDlist=importdata(MDlist_path);
RNDlist_path=['D:\First_Project\New_241127\Original_data\Total\RNDlist.mat'];
RNDlist=importdata(RNDlist_path);
RNIlist_path=['D:\First_Project\New_241127\Original_data\Total\RNIlist.mat'];
RNIlist=importdata(RNIlist_path);
RNTlist_path=['D:\First_Project\New_241127\Original_data\Total\RNTlist.mat'];
RNTlist=importdata(RNTlist_path);
Sulclist_path=['D:\First_Project\New_241127\Original_data\Total\Sulclist.mat'];
Sulclist=importdata(Sulclist_path);
T1list_path=['D:\First_Project\New_241127\Original_data\Total\T1list.mat'];
T1list=importdata(T1list_path);
T2list_path=['D:\First_Project\New_241127\Original_data\Total\T2list.mat'];
T2list=importdata(T2list_path);
TDlist_path=['D:\First_Project\New_241127\Original_data\Total\TDlist.mat'];
TDlist=importdata(TDlist_path);
Vollist_path=['D:\First_Project\New_241127\Original_data\Total\Vollist.mat'];
Vollist=importdata(Vollist_path);
region_data=[Arealist,Cthlist,Sulclist,Vollist,T1list,T2list,FAlist,LDlist,MDlist,TDlist,HNDlist,HNIlist,HNTlist,RNDlist,RNIlist,RNTlist];
% make site & covariance
covariance_path='D:\First_Project\New_241127\Original_data\Total\Covariance.mat';
covariance=importdata(covariance_path);
temp_site=covariance(:,1);
temp_list=zeros(size(temp_site,1),max(temp_site));
for i=1:size(temp_site,1)
    temp_list(i,temp_site(i,1))=1;
end
temp_list=temp_list(:,1:(max(temp_site)-1));
covariance=[covariance(:,2:4),temp_list];
% adjust covariance
temp=region_data;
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
Region_input=zscore(temp_result);
save_path=['D:\First_Project\New_241127\Make_input_data\First_step\Region_input\Region_input.mat'];
save(save_path,'Region_input');

clear;
clc;
% connection
MSN_path=['D:\First_Project\New_241127\Original_data\Total\MSN_list.mat'];
MSN=importdata(MSN_path);
% reorder
connection_data=zeros(size(MSN,1),13041);
count=0;
for i=1:161
    for j=i+1:162
        count=count+1;
        connection_data(:,count)=MSN(:,i,j);
    end
end
% make site & covariance
covariance_path=['D:\First_Project\New_241127\Original_data\Total\Covariance.mat'];
covariance=importdata(covariance_path);
temp_site=covariance(:,1);
temp_list=zeros(size(temp_site,1),max(temp_site));
for i=1:size(temp_site,1)
    temp_list(i,temp_site(i,1))=1;
end
temp_list=temp_list(:,1:(max(temp_site)-1));
covariance=[covariance(:,2:4),temp_list];
% adjust covariance
temp=connection_data;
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
Connection_input=zscore(temp_result);
save_path=['D:\First_Project\New_241127\Make_input_data\First_step\Connection_input\Connection_input.mat'];
save(save_path,'Connection_input');

clear;
clc;
% hub
graph_path=['D:\First_Project\New_241127\Original_data\Total\graph_fea_list.mat'];
hub_data=importdata(graph_path);
% make site & covariance
covariance_path=['D:\First_Project\New_241127\Original_data\Total\Covariance.mat'];
covariance=importdata(covariance_path);
temp_site=covariance(:,1);
temp_list=zeros(size(temp_site,1),max(temp_site));
for i=1:size(temp_site,1)
    temp_list(i,temp_site(i,1))=1;
end
temp_list=temp_list(:,1:(max(temp_site)-1));
covariance=[covariance(:,2:4),temp_list];
% adjust covariance
temp=hub_data;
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
Hub_input=zscore(temp_result);
save_path=['D:\First_Project\New_241127\Make_input_data\First_step\Hub_input\Hub_input.mat'];
save(save_path,'Hub_input');
