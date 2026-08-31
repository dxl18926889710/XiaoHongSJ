export interface postObj{
  id:number,
  postText: string,
  rightCount:number,
  answeredCount: number,
  timeUsed: number,
  createTime:string,
  likeCount:number,
  nickname:string,
  avatarUrl: string,
  isLike:boolean
}

@Observed
export class  PostInfo{
  id:number;
  postText: string;
  rightCount:number;
  answeredCount: number;
  timeUsed: number;
  createTime:string;
  likeCount:number;
  nickname:string;
  avatarUrl: string;
  isLike:boolean
  
  constructor(post:postObj) {
    this.id = post.id;
    this.postText = post.postText;
    this.rightCount = post.rightCount;
    this.answeredCount = post.answeredCount;
    this.timeUsed = post.timeUsed;
    this.createTime = post.createTime;
    this.likeCount = post.likeCount;
    this.nickname = post.nickname;
    this.avatarUrl = post.avatarUrl;
    this.isLike = post.isLike;
  }
}
//获取所有帖子
export interface GetAllRes{
  page: number,
  size:number,
  total:number,
  records:postObj[]
}
//获取所有帖子参数
export interface GetAllParams{
  page: number,
  size:number,
 // data:string,
}

export interface UserInfo{
  nickname : string,
  avatarUrl : string
}