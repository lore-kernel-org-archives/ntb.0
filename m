Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797609537;
	b=kOLEsimR8+GIBt9tKMwxZPdcuO1uY1YTaYzeUJZmebq8aDzDg9TLdNj3qaoht6D+6Tdz
	 nNC1xPQDFC4f5CbYcdTuAyaYU2b84emKAsZCRQFesA0G8Ahcbz2s4aapOolGpFZyrPkRe
	 /9YRaZgQayKEjMD5FxQZPGqY86VdPOtZBoMLHpUboLz61pnuP7FNqnxzVKT7r35pMSafp
	 Z3BAgO9kvKvpxzlkahRZx8Ozt1QHtrB5t5oeMywrHELmLYNJZDweYo6fc9RbfvMg0Kn6t
	 bJTpUvwb7Ib97y9coVwKrdYGygOU0FC/PlGeFTUNyEcxxw+NejlaW6d1/quKMwaMTSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609537;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=/ZlNR7RXMu6HtoyHlqopfkrW0rLiUlLTiiIhXqn1UHQ=;
	b=w1ApNyqM2fEr4E798jdRP+pKGqSnYK3mzeKuuM/ngWGd3DYdcuqUvLxICNNMufhEzNEL
	 l108e+Yp+VN96T402V1HZH51GX+Dmagp5Bc5T8w8W7IXop+6ctrB6Gg6vsRJCdQP+2lei
	 FCe6FUmb3FZ8mPjlkHxvr9bPuAla6KK2DYh8ByPcl92o+RrsOoD0wCkpBqPrYpghSmkHU
	 2Pkc15Y8/kE+aX8YtYDXAnxa4DeUnYOyXL8BnHA6Kj47fdqg30wUtBmi/Lk2xVHFaGIzo
	 V+mBEbQ5ErQrMraSvNLLtdrUBZMzcYpZZj8c7dVfWRFtGdbdXTN81gf5X/I9UQmE9Tg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=l0YDTCF9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.29
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010029.outbound.protection.outlook.com [52.101.69.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48DD6606A68E;
	Fri, 18 Dec 2026 15:58:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48DD6606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=l0YDTCF9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IMm4++lAIhB2Hp69jZRarIQenjU6FhTejVvG2bATVMMp6to9lu9bUY4DwbMSj/tBpXlp03lM8Ljrn+wYDvyczYeyTYtZK9S2pDyf4PWBGxAdQzTcMe0GECu5W4iult0VSNLr8p8mVgH8KvwZb19H4Il7pHixMxz7VHKOnfqDKJDvFGZzkXbcE5OAjT7DNv8PrO2oj2NcKKKhNfpctoTcyPX1p97U0k6TJCEwjFR+rt8mIbJ/8xZscTRZyMPcZWmri27mJq2nldbso6OLZj35Euwt34ea9V95L1FZJRgeEqQd1tybEGwwG2tGjucQzuv9kU76AHoRX5ZnTCq3rptcFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/ZlNR7RXMu6HtoyHlqopfkrW0rLiUlLTiiIhXqn1UHQ=;
 b=rliaUro6cvdwNR/6v7xVOQpbsKcoD+PqWUBI3/K8F6oqCLFfyYCRvbs1xRhARG4eTsDRiTB1x+0q8w1Z9qwvO56suEbp4y+Oa1Y7Mii8d6ATAZd7/QQGmzwRySiOKH8myINDo4+iI6Bu3HYvslBsQKfYOqJOEFeC8amWguNwyuY0qJ8SyOTbPhWUFeFuGwmiPdW7LRKMsBtAjDZYHzr65xgb/aCsZRlb82+ixPUKvjHmCbfV/M2eiJQwdnBpqr7JPUn4rfWuwe3wDdeTVHlrMGmpSQev+3pThsFGi+VgH6sk7nzHEAMRjiAVNDe16OT5k9wpSFJ5TD3bbIc3x43JUQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/ZlNR7RXMu6HtoyHlqopfkrW0rLiUlLTiiIhXqn1UHQ=;
 b=l0YDTCF9aYJt2nWunmb2wYML59d8c7g6FIS/0naFZzL1Kab5Pv6L3/2syuEY3NAm6BLRUCUSoAdMNMpAR6fWzT5P49dHKDKaDOv3inlqfixHwBSV7M1LTcDEXJTb04VlIUfCxCFw8tKSefyMdekfkIjphT6f/yP3+SchdEkspOGhmoPa09hJi+12MKovVF7foA+YDjZBkDhRgNYQQlBvSmrMTeTXAIZY2G0/lrjGHlCXeDc4bUJqG5RoUeGkHIAZDq5k5Zx8rwIgEazotVZDVUYc2eBxtI0QHgfCvVl8KywohlsapIHTys7TjfqU1fz3pe2H8cjxSLdcu/Z41qTYMw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DUZPR04MB9947.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 15:58:51 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 15:58:51 +0000
From: Frank.Li@oss.nxp.com
Date: Fri, 18 Dec 2026 10:58:23 -0500
Subject: [PATCH v2 4/4] dmaengine: remove struct dma_chan::dev
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-clean_dma_chan_dev-v2-4-a34e6cb3656e@nxp.com>
References: <20261218-clean_dma_chan_dev-v2-0-a34e6cb3656e@nxp.com>
In-Reply-To: <20261218-clean_dma_chan_dev-v2-0-a34e6cb3656e@nxp.com>
To: Matt Porter <mporter@kernel.crashing.org>, 
 Alexandre Bounine <alex.bou9@gmail.com>, Jon Mason <jdmason@kudzu.us>, 
 Dave Jiang <dave.jiang@intel.com>, Allen Hubbe <allenbh@gmail.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>
Cc: linux-kernel@vger.kernel.org, ntb@lists.linux.dev, 
 dmaengine@vger.kernel.org, imx@lists.linux.dev, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797609505; l=991;
 i=Frank.Li@nxp.com; s=20240130; h=from:subject:message-id;
 bh=HK0NrNLDqx2NyQ71OMoPsljXLDU95gK4F0d2WmGf0zU=;
 b=fVCU8gVYdRsXuwbxKf7aLIXZ5QpRwFtzmP5bxHZcLVp9VKCiQ0nC2OXenIHi3oSr0t9/BYAMz
 d5Emv31iOYuCko63fVGBDKNhxmu8mJvuBhY2tEcTxoLefUx71yNwASf
X-Developer-Key: i=Frank.Li@nxp.com; a=ed25519;
 pk=I0L1sDUfPxpAkRvPKy7MdauTuSENRq+DnA+G4qcS94Q=
X-ClientProxiedBy: PH8P220CA0034.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:348::17) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Mailing-List: ntb@lists.linux.dev
List-Id: <ntb.lists.linux.dev>
List-Post: <mailto:ntb@lists.linux.dev>
List-Help: <mailto:ntb+help@lists.linux.dev>
List-Subscribe: <mailto:ntb+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntb+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntb+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DUZPR04MB9947:EE_
X-MS-PublicTrafficType: Email
client-request-id: 6ee35573-a699-4a21-a16e-95092d09a783
request-id: ba624709-d6ab-4de6-f2f5-08df5d1fcf87
X-MS-Office365-Filtering-Correlation-Id: ba624709-d6ab-4de6-f2f5-08df5d1fcf87
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|1800799024|366016|376014|7416014|11063799006|56012099006|6133799003|18002099003|22082099003|261021135927099003|261026130827099003|261022113327099003|261028144727099003|261022105027099003|261022075727099003|261022115727099003|261021123027099003|261021121427099003|261026140227099003|261009223027099003|261102123227099003|261026121527099003|261021130227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	iM7JEMPQtOadMMFrA5wVpnqDOoyM12KxlGkiJFI8TrTkxIs+wW3cMBTzphFhIaf5/ZwYUl/7h83XW9rLzJSF+upvzjLOqFzX7q8uz0Di+srQBIWnM8VJUF2mD34G9B7tHIQFvdFvHn6QG91qLxrbwX9R2RD0MYkMSibrEcLN7yX2an758q+lwF2BPWZrOKqcYzxgM24RKyXvqs01cjmDZfHIYo+Bf2Gjt2OChoKoseMDOGJRIa5TUyTVhg1EI739TUMvH7MWtO5KM5gNEHc3nC6/TyoCArUi290gvMXDFPHR6pBo3m0Txar05juwfuLdydFqqp+WpGzn9uvw3g08VQ7HsbC5A9PApf8xqD+yIyYj/vN3uyQosGxYdB+qkTBZP9oLYyCEQlEIrLcnn1iZs+33UykKaHg3XAfPVXWimbFSJTCbhADWkpimhfyE0JK6iGWkIvs/U4ihkJIW798I/A9cQzPlSXsu7UeOGCunMDJe93RmOkBTHZV9H4CEYyJjvMviLBzwNQJqYqikUXy+HegeIBkpY5L/YL1aPGGji9uRKiCbJm+ZMTEYIDnQmIf5AmaNfBwKGbSjiGXTbAwoL7j1uAkkxNrelJXwepiWLQh3KVP/3dpR/EbgLIUaJo9Z6rMCxWSmGHOnq55DnNwSi7W2OKWwZ0zBYjzPKaUYdMM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(1800799024)(366016)(376014)(7416014)(11063799006)(56012099006)(6133799003)(18002099003)(22082099003)(261021135927099003)(261026130827099003)(261022113327099003)(261028144727099003)(261022105027099003)(261022075727099003)(261022115727099003)(261021123027099003)(261021121427099003)(261026140227099003)(261009223027099003)(261102123227099003)(261026121527099003)(261021130227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?azFEL05VeFNVNVAraHJUWnRsam5HZGRyRXlTTTd5YnJTYUZESEsyeGhEOE55?=
 =?utf-8?B?T1ZzMDJiV3ZOdkhVSWEwaUdpM2x0Q0Z6NGpEMkhVVFRZckVMN2h3SDA5SVF0?=
 =?utf-8?B?K0FETG8xM25mazl4cksyTk9UaWU1REFUMlZGL2VsS0kvOEpET2tVa2UzM24x?=
 =?utf-8?B?V0xDcFpoaGNvUFVUU1NtbW40U3FTNWpsdlRUT25xTzFYUGNEMjUxVHp4MkVH?=
 =?utf-8?B?YlJwQTUzd2prV3dYNnJhZmVJRmkxWVovMlRiTGNGZ1M4dGE2MHM1OGhqZFY3?=
 =?utf-8?B?NHo5eTdjbm1yZW1tSVlKREdpUk45WktWTmZpa0lJdnJ0czR6NDBjUlA2OW9C?=
 =?utf-8?B?a1ByZlk1RTlRTzNPdmhSSWNiTlQxekZORStNOXBYektsalcyNGJoakZ5V0tw?=
 =?utf-8?B?S29SQWV3MWNQUlJBUG1KQUgxZ3FOdmR5V2hTaHdlZkRqOXpJRVdwUERNK3Uz?=
 =?utf-8?B?NVZlSDNjWmNzWFE1ZHdLZEF5eDJtYlhJcGpNVk9mSnVUSmdSYkUrV051Y2x6?=
 =?utf-8?B?anRQbENKejFrV2JEak05Q1IvZWhvUHVlb2pFclUyTGhjblBpVVFpbmRyamtB?=
 =?utf-8?B?OHZ4bGg4ODJVSkdWemNPS25lT1VLV0hsMU9Qc044VGt0THIzVmdKa2lzd0Yv?=
 =?utf-8?B?TDdPN1BNOVgrUUpvWGsxTkZpemJsOWRDYjhRUVQ5VWgwSzBjVVRxSCttMHJP?=
 =?utf-8?B?ZnR2Y3hhd0VyczRzTTh2VlBtcXQ3WkFDQWQwai8wR3IvQTN6NmllNkVXVThW?=
 =?utf-8?B?VXB0UXBNc3dmLzA1eCtVYjJPbjhPQ2dFRkwrZ3Z4dlVzTVlyOUZnWjVHbVc3?=
 =?utf-8?B?aU50U1VXN2xmRXZBL2h4emxXRlVJU1F3MW9JK1U1OURmQXhpWExzOHBkYzU0?=
 =?utf-8?B?NEZmTzRhQWJxZWZJMU5XM0pJUEVSVkM5NG43SGhQOXo2R1RnanBtNzhqVnpH?=
 =?utf-8?B?RFVVd1cvZUsxQzVMYnRRYllHMTJJN1BsbnNoNzlsWldDcGZ1NlU0YzVna1VP?=
 =?utf-8?B?T1F5dFRDKzJSb0l1aG0yQ25RV0wveEJqZTJIcis1aUJ6RmhrU3ZGRXhvNnRO?=
 =?utf-8?B?Vmpac3FzTGVBNnNJeFloQjVBT29ObHY0NGxVQVZwcUxxTTdFNEhGaGZlc3p0?=
 =?utf-8?B?VjNvRGlwNXA0SWFJSnh0S1c5OCsya1NqRW5DeUYyeWFOV0tWNERHcTNRQThH?=
 =?utf-8?B?ZTFwZWR0UXFkUU16MHVKUGprU0VJZ0ZkazVUQjFQODNuWXZhOFBKREE2dnZo?=
 =?utf-8?B?MzlnT3VvaU4wN1kzeXBsWlZvQjhLK0R0ZlhCRFBneEpyQXBRbEkzTzBSRmtI?=
 =?utf-8?B?S0gzVSszOVNxNDdKM2NaMlhnVU9RYTZnMlpSVjlKT1RzSHpobnNxNzhrKzNZ?=
 =?utf-8?B?QW5FMlNQR3pHQy9YUVhGS1lKQXJCN0wrOFJUVjl4L3hkVm51NGJ5ZzhOTWV2?=
 =?utf-8?B?ZWdQWnlIQzlKbWpPQmY5WjRkeGhxUklkdlRoMjVvcUxDdVkzRTdUM3Z0S0pL?=
 =?utf-8?B?VVNwa3pMTzUyVkhpTURYMzFJdjNtUXU4cUJ2NGJVblRXY0U2ejdWVGRsb0tz?=
 =?utf-8?B?M09iU0tNVW9ITldRTUlURCt1eklVZDBHSnBLMUdGcURoVmtKcUl3b3VqNDcv?=
 =?utf-8?B?RXBHQlVaYUtEdG0ybFo4NS9UaEhrL2Zra3hid1NhUXo3NjlDcENmWkduclRJ?=
 =?utf-8?B?NTFtbUZlNHRGWC9UQzN6M1VoNlBrMkhyeDl4SHlLbEp0aVY2UjFTaCs5Qnl2?=
 =?utf-8?B?WkJqQXlleGJGbzFaaFNNNXRPYktGRS8xM0IrQlFrekhVN2ZDK09URnVENmpM?=
 =?utf-8?B?UlN1K0VrNVdxTDdLd1o0cnZJOXorMDVsVEMvay9jaEwvVHZVazllOUhHVW5K?=
 =?utf-8?B?ZUluL3MzM2FOUzQxSUw0bzdjdEJrS1lMaXc5cDRqMEcrOFF2NkxRRElLcEtH?=
 =?utf-8?B?bDF2R280WTk3UUdBSG0wTEo3ZTdWYVdKcEJCR0MxVXpCd3ZzMXZtaE5lV2ND?=
 =?utf-8?B?alhFc0dYbi9SK1QvbXpyNytNcThtRHlvVVFQREUvSXdkVjhRcnVxMXE2cjlt?=
 =?utf-8?B?SVRyaUVRbkV3VVhPaHFyaHZRQkV6V2UwZVhPT1VCTndjZlkzdHJudDNyNnU1?=
 =?utf-8?B?SloyTGh0dGZOelZkTGRjenVrUFpzSk5EWWd1TEtrSW5sWnZDclRCQk1hTm41?=
 =?utf-8?B?OEtOdVVHOThDRzEvQVhjd1pJd1MvdzVQMk1wd29rVVNqMllYYXo3VUdvTVdN?=
 =?utf-8?B?SkhzcHlreUFPQWx5akxIaUhvTC8xRjBYL0l6K21iR3dyRVkxYkdhaDJ6OFRC?=
 =?utf-8?B?c2p6aEkxZlMxcDYzT0NQTGFCelVVY2NJN2dhRGoxMlVPRGNmNmdxOG1rMkhw?=
 =?utf-8?Q?HDm5aSwHTQOBycVH88FiEHx7S7jRCFrVEzsp3?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ba624709-d6ab-4de6-f2f5-08df5d1fcf87
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 15:58:51.7724
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3eQfJInc5XHQHIJVJuiTRD6jfx6HCflSFak50+E6Zij1KfVGW2EBDqklxbKdcLMoJ9MrM839Ji3LSHA1Mst65HV684td/AhqGf1giJsZuxAsqCLEXBU8H1pUGEEUbSKY
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DUZPR04MB9947

From: Frank Li <Frank.Li@nxp.com>

Since commit 6ad1b49cc30d ("dmaengine: add union chan_dev for
dma_chan::dev for clarity"), 'dev' is being renamed to 'chan_dev', but
code outside drivers/dma still uses 'dev'.

After finial user of dma_chan::dev change to use APIs. 'dma_chan::dev'
be removed now.

Signed-off-by: Frank Li <Frank.Li@nxp.com>
---
Pass allyesconfig
---
 include/linux/dmaengine.h | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/include/linux/dmaengine.h b/include/linux/dmaengine.h
index 805668fbe4376..6de2a196c38ef 100644
--- a/include/linux/dmaengine.h
+++ b/include/linux/dmaengine.h
@@ -352,14 +352,8 @@ struct dma_chan {
 
 	/* sysfs */
 	int chan_id;
-	union {
-		struct dma_chan_dev *chan_dev;
-		/*
-		 * Use chan_dev; dev will be removed once all users are
-		 * converted.
-		 */
-		struct dma_chan_dev *dev;
-	};
+	struct dma_chan_dev *chan_dev;
+
 	const char *name;
 #ifdef CONFIG_DEBUG_FS
 	char *dbg_client_name;

-- 
2.43.0

