Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797538636;
	b=onyeWSpZ5gQOlqsLfhww7kCZp8PlbUtsisIZTDIrdk2k4yRD1ZgxPLKgzpDutlLxPj30
	 5icITcBreCZc6DvVW7L0rpyG9jTm2T4k8O5U5YvSnLU8LOH0Ec/Ada4TwhWyIYE4fvuIu
	 iNniP7Au5N2baHmNQ7t1cBCugHJYW0bE0ITf3t2k9MYAACyLQzOdepvcOvfVgVDAtfHSd
	 huvIURB4KZCYh0rpvc/DiMukMGsxWK/q0Zp4eVOl2H9DB0WdwTTazl0g1/J0SXY6en3qm
	 46c0nXiYMQCl7zrPc8DrDT0mhE0Ud1icGr1M+GlsVCZN69i680Y6HvCgkNxJBX5Y70Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538636;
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
	b=xj+rQgQJMB06w6/fWAA41eqxJo7iCsHHK9+aqXEuaUqFEw9iOI2Gs4tk/+ON6UPJHkvt
	 suvhyEaOO9wA3Mu+VP32cwRYDB/5EjLOD05ZjaesksoY9UEyLeQGT3XiulTWVtbSfKY4+
	 7Z9grU893KurfVEjCt7cV/DptS06/TzUl4aX/FJDg/iqE+Gn+li4WCFF0/9s0la+zp/SB
	 ePDj5nHBIquMvs4ckhnp//VN7DpyrVDkriDe+NJz92Ld59Sl1bOO+04obPZAPu4vdUW/b
	 TgjA15q22JkmXidDXQaNv0yO3HZx7WK2YVk7W8bvNpVmodswuUUMFj4jgIF5f1JMaag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=cXjB9H3C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.41
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013041.outbound.protection.outlook.com [52.101.72.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C64E606A69D;
	Thu, 17 Dec 2026 20:17:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C64E606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=cXjB9H3C
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ggskTEKdVMYtDkII3Ru8MWH+bxwrQUuMGyU/3cZd5rbssbGSrzZ6D6cxDIYi/e0jrAVI8MzvV/mxaFwr+gfJnhoB2JLGF2q1orlmIkffLoGGILao2/jRjgCprpJQ1yX8Io//2lbhZFEGHznCkrBCqD04iFIrQclx94AfDF3ET1bxdNt+qvbB0S7phQW6myYGqFz6vwlcXfF/JDTVGUzJvbkEaKli9Xk+olZfIWuN/WUQBQ0fXOCoIvGDhPT9S4UVV4mok3vMvpN1vKNdTxcoGwcYh9qzlo8v0QgYlsYqHQPSiRncZe9fgZQXkSfjCX3OdUQfps8WzzCVwb/ZjKP+rQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/ZlNR7RXMu6HtoyHlqopfkrW0rLiUlLTiiIhXqn1UHQ=;
 b=KN0Jr8wKX6Ec+jQJmXZ/j/oF0uuCwP1SUetubQM+2wt7tzlEqep3XzBhXzmS1wkT28EaA0OqQkPBn86yzXdT4Fz4I/gU3FjI8EKgC/R630Qhl1CY8Vpg6kJWrlTNBNPGwrBSLSuGAiF6hoVtgSkFbh50UPFVKB+OQdFEBPoC73LKouZHRW/nIT4SyhAvEsrjvEwpmwwAOQJpdKOwme+C8htSXGQm0K3neP9+YQAcrclxFDEp0EI8kdnPWatDaxCQXXsoKQRG2Llhb+Flxyo+VQIP7Tmhb5lX+wz/NHCtiZqPlBlA8/PGXyBE8Joks3t4CPtAIWSr3TBWONtoFadbcA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/ZlNR7RXMu6HtoyHlqopfkrW0rLiUlLTiiIhXqn1UHQ=;
 b=cXjB9H3CdX+xnrJvwapJciVh7H3ZFhilxrvtXNSnfynyBKXaPAMersT95XuQPKNBdfomIcvsYVzqisE1qYT+b40Pc8SD31wH8f0HcMfctSJLobUysT7hYnQg3PScQpVnB3aCnKsYyQ4pk5+u+j485XxDOaKQhQrqyMxKsyMxPHSjqxqsdqhfAOyBne3dK99X3fryyScPP68Hy1j+ic9I9VRdChF9fvtRCT8Aso7TujVCHurTawa5npwO/AyresZHLKTJPPb17YsREaOOkjwYZAiQ/E+Y/er9jw1UvBzJiHkrxv9QWyrWAGLqPTlnNnL+0Jerk4sj1PYYVrhZ1uvnMA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DUZPR04MB9793.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 17 Dec
 2026 20:17:05 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 20:17:05 +0000
From: Frank.Li@oss.nxp.com
Date: Thu, 17 Dec 2026 15:16:43 -0500
Subject: [PATCH 3/3] dmaengine: remove struct dma_chan::dev
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-clean_dma_chan_dev-v1-3-9c8c428984a8@nxp.com>
References: <20261217-clean_dma_chan_dev-v1-0-9c8c428984a8@nxp.com>
In-Reply-To: <20261217-clean_dma_chan_dev-v1-0-9c8c428984a8@nxp.com>
To: Matt Porter <mporter@kernel.crashing.org>, 
 Alexandre Bounine <alex.bou9@gmail.com>, Jon Mason <jdmason@kudzu.us>, 
 Dave Jiang <dave.jiang@intel.com>, Allen Hubbe <allenbh@gmail.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>
Cc: linux-kernel@vger.kernel.org, ntb@lists.linux.dev, 
 dmaengine@vger.kernel.org, imx@lists.linux.dev, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797538604; l=991;
 i=Frank.Li@nxp.com; s=20240130; h=from:subject:message-id;
 bh=HK0NrNLDqx2NyQ71OMoPsljXLDU95gK4F0d2WmGf0zU=;
 b=6z5zuDnU+Cmutf5GhRyqxSZKpyQi7NoZE36jWkTiDKMq2faQ+seaWJyuHkdSPOjA4iSMQf1MD
 cAaqpNs9T/ZCsTxiUkfW2JwqK8uIvMQKy7fVxsySJS6d1c/0+M824u7
X-Developer-Key: i=Frank.Li@nxp.com; a=ed25519;
 pk=I0L1sDUfPxpAkRvPKy7MdauTuSENRq+DnA+G4qcS94Q=
X-ClientProxiedBy: PH8P220CA0005.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:345::25) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DUZPR04MB9793:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4f28c520-0f41-4b38-83ef-7684b148d806
request-id: b5b6692b-f4da-4f70-d3e5-08df5c7ab84f
X-MS-Office365-Filtering-Correlation-Id: b5b6692b-f4da-4f70-d3e5-08df5c7ab84f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|19092799006|23010399003|7416014|376014|18002099003|22082099003|261102123227099003|10067099003|261021123027099003|261022115727099003|261021130227099003|261021121427099003|261022113327099003|261022105027099003|261022075727099003|261028144727099003|261026130827099003|261026121527099003|261021135927099003|261026140227099003|261009223027099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	A2Zn00zDXv0kjhYiZ+Rs/cmj1Z1/dm9robthljRtzGqNVC++GUCtCeqeFTmLtFcrtzTKcxwvw8mgA4JcdlLYthcnpP/KIKx/qavUHuveXZk5YqmHABjFGXS92Wzv4xDjjROTAQ365tdF3Ltl2I7TqsbS+uJmVSqqzsFzMwgEziLNI9IGgSPE404okIHApcZyZv8/Rt8Pw14B7F3VouDBy7QWhzzDZLqBH/85vEz2DUN+1Y4thXPGwhRVjqVQH9XdNWvRguXscyClKv83vrXt1lyamyKvlOSenqF1Z4F+8CwdDRWra0fUG2JI2704wBha9uedTjA5qw6iIAWI5vyc8RGA7vitNIHD7IIRBp6Oz9d4tlAR+vQOI66EHy0XjN8lNrxSlIoeCWGIOpsHHXnBpXrINbGYiMKTTKwDtQ1hD5eEjeN/O3Eb+7BM8T0/XHU84nNrMJQbqYe10jx66NxgeuQLdAD4sEfcgOUDIS3Z0P0vw4Ktog+jbYNeZ96u5LtvvPh0eyVrqQ7E9+SpczKVAfUgKViRH5BXSg6s4SIZS2EiNki3jvzIZt0KwbnXLbkhaDOL/LaKgdJrJq7RaBceInVkX54Rbz91e1SmFYZXsk14ENzCVwUXiHWoCS9umyk0S72yI0I9+uHWplti9pj5FjUL+hUJ12DV8aFdfZuVKyw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(19092799006)(23010399003)(7416014)(376014)(18002099003)(22082099003)(261102123227099003)(10067099003)(261021123027099003)(261022115727099003)(261021130227099003)(261021121427099003)(261022113327099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026130827099003)(261026121527099003)(261021135927099003)(261026140227099003)(261009223027099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UTRDaEJEUGNMTzdyVzA0K3p5b1BFTjVkT0JDSHphSW0wSjVCbkRDazg0U0ZT?=
 =?utf-8?B?SURRWnlzSmNSK3Rma0lDY2dsZm83VnJSeGZWZThxTTMzb3A4Rkthdzdhd3Zq?=
 =?utf-8?B?VEdSU0lNRERuN2pLZERDZC9JbGswT21XNWlmMEk3b205R2xLR2tBZmhFUHVh?=
 =?utf-8?B?YzJ5ZUdPN2Z1cDAxd2V3NStHNHpIRFFOSWZLN0diU0dtQkFkVjNLd04rYlB6?=
 =?utf-8?B?dS9kd3dCR1RGUm02OUdlZm1tSTJOWWtPT1BQZW5WU0ROdFlXTzZpVzJSOTgx?=
 =?utf-8?B?ZituSlJ0THFMYzBQeEFRM2pyaXp4V0VvQzFJRkxoR2ZGT05tTEVGb3d4bkFu?=
 =?utf-8?B?RmdXOTJxd3Q1Q0pYMjgzZldxaVNjcUJabC9LenNTVHF3OHdVaUZoWmlZQnFh?=
 =?utf-8?B?NWhuTDZDQ1I3R2puY2xxc2ExSnFOZ3RwUEFYc3hGTXEyblMvUGx4NzBrdTlt?=
 =?utf-8?B?SVRGakVscXd0ODdjTE5JVWZZVm9UWTVDREJGVXpteEpkYS9TS1gybzVUbWZ1?=
 =?utf-8?B?QVV0RjVaNGtCd242ZE9BVCtDMU04eFJaWTZEeUl0R3psaU0vYjM5WFpob1RQ?=
 =?utf-8?B?cExibEczTEY5dkEzcFNJTzRFaG01RWdldTF3SVVOdmxKcy9Ca3NOOG4wU0hk?=
 =?utf-8?B?dy9MalFzUTdtQXRROEkvRDZ2dm1WYVRxUzhTeTIvdmduWStyT3VmZnI1aUNX?=
 =?utf-8?B?S3ViLzlEWDZHeWZicnozamVRNmNERERLVFlNTEVOalU1eXNPUjVtYStFeW5S?=
 =?utf-8?B?VmxVenUrcDAvWXFFU2pxU3kvTHZyK1JSNGtjODFSaVlwOXF3TVhPc1hxSE9M?=
 =?utf-8?B?NlEzbEdEMWw4Q3BpcnlRZ1I4byt1QnBQVFpiZnRGd2M1S2o0T2FzYUdITEF0?=
 =?utf-8?B?MUNaR3NqNDEvWGw2YklqT09vaUNZODZCQWNiVElENDNGb2FpcSsrRTREOEh5?=
 =?utf-8?B?U2tCZVFCT0N5cjA0eDY0UUFjbW8wcnBOa2o0MWtCaHJTaXF6eUk2VkFsNGFN?=
 =?utf-8?B?Y05Tai9CSHVvNTZVYlhtN1NnMmdHSGM5RHRaUDBNc3lZVXBMV1lBblNpRFh3?=
 =?utf-8?B?dVB0MHA2T2M5MGJHbVQ0c2drUEcrYmwrbUpSd29jdXdHQXhhWndOWjNsMkZ1?=
 =?utf-8?B?Z2ZaUDQ1enZmWVpXNzhKVkNKc0hsNEFwZFJIWkFNNlBRd1RqNUJicVErSU51?=
 =?utf-8?B?c3dIakcvWmtlV0tNeGlvY0llOERnTDE2TlByYnR6bFdiSmNxcHFqZWtJaG96?=
 =?utf-8?B?OHJNWXZPKy9xMWlIVy9YV3FHNG5hOWNPQ2NuL1BDNXZDbHNmcjZMRkozMm5q?=
 =?utf-8?B?OUF0SXhtUDV5K0dyMWZaR3dhU2tBQy9ZSnU3WGdLKzV3RXBLckt6Q0RTbzlQ?=
 =?utf-8?B?TjdmcG8xSjgrQjVuOFVDbTlMaHpDbDg5NTlJcld1MFZBUjFrczRFbVNyMjNw?=
 =?utf-8?B?bnhMZ0haRXhpTVpINDd5Sm04WkIxK2VqMjQzT3NuVVNZTXVkUVNoYnJnaVBw?=
 =?utf-8?B?YmFwZ3NTVktibHlEMklPeldKTmJqdk1HUVJON0RTQ1dQay9hYzVXL0dvS3Az?=
 =?utf-8?B?bStXUjdidnVxUVh5SlRLQTZQYy9mNldsNm1HQkdvL1BqdEN3RkxCekJKTVhN?=
 =?utf-8?B?V3Rzb3I3U0FqNWk1Z0FUQVBxdTI4NFR2ai9UdmpzaEZmdmd6TnFkRWc0bDYr?=
 =?utf-8?B?RCsyTUpMTVRXRHRkM0VDc1dmOUoyYm8vMEdsY2pUSnVYem4rYnRwdjhYQ0tK?=
 =?utf-8?B?dUs2WGZMSGpmbzhnYjJmc0FvSWxhbEJkUXB5MkJSZWlXQ0RETFFmcGpiOHRI?=
 =?utf-8?B?Yk5aczcrTTBBNDdqblhUZDdlbFk5SGdSb1cwcFF6bjlpT0U1U3RMVEV5K0FJ?=
 =?utf-8?B?czZKQkpPdlh0K2VqYVI2R3ArQkljRXgrR2NLS0Nna0lkbzQxakszYzhiTVda?=
 =?utf-8?B?UTVQd0FzM2g2UDNBT2pVbjRLTzhJMEtkTkhpcDhYckdUTU1NSzM3aU1CbXpO?=
 =?utf-8?B?U3B6K2ExUzAyck1tQlplYy9acVlPdnZuM2MyMm9wMnBTYXg0bFEzVVp0NUxW?=
 =?utf-8?B?cFcrak0xNDJjZm1ObjExN0ZVUDBJdU1Cd0t0S2duRVJyQ1o4RE9wb0wrQmk2?=
 =?utf-8?B?SjZWVmlRYUxjT3FmM2JyZHZpQWtLVGhDVjk1VDhVZk9lamxzV1g1UTUxWk00?=
 =?utf-8?B?THF0MnJBMEpUN1ZvMjVBNFYzOVlOSUROdm9XcXdtSjBnWGFFaytaV3Rlemh1?=
 =?utf-8?B?V3puYmFTU3NKTzgwNWhmbENZMnFnaXhqK0ZSV09aZHUzYlp5akhZakdJMDYr?=
 =?utf-8?B?Y2g3TG5iUzAvcHN2dzdsclZXUUYzWXdFZjRkdmVCNWQwYjNFR3ZGd2dqK0RV?=
 =?utf-8?Q?VtBXuN3mE1hzlG5Hj8KwDtUMr/FloF5FVxn9N?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b5b6692b-f4da-4f70-d3e5-08df5c7ab84f
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 20:17:05.8530
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wrEmbRsrc/baIyQp37c9asH7Wia2C3IKYKCnFEscP55Nq4XB8W0UwOmOp4KkO0JSVLljj0LqxgPfl/kEAQ5sdXgSbRAwOFSkp38y8GBiI1p5ef6iQsIw3GsGLQT74MZM
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DUZPR04MB9793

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

