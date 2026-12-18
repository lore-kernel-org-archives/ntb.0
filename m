Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797609515;
	b=TiQoe3gvMD6WbiaWgAf04wBuaLzhSs13hgsOXyDo7D8VHsE+gBPMkRZQtnI/wMYAuDvR
	 epNeAHrnAw2rBd1GS5QWFz+FgfH9UerVXaLxqFhl6upZWaduAv8qopJETViCMwxg5+OsN
	 MMCTVzYUVPtD7hgKsOBNran5CEQkX0HM2vUdf7VbVZQD++ENTMFrwhY5qdGszIeNuCaWq
	 DYQQoUSZLTzTnPmatFFUAvEWeNzRcP9+ZGkwQgKrcjvm0P75mULVAuv5Ungb+RePdM2rX
	 LK/Y0VaUb9URE2C8ku6YTsBVkHkWZLR2Oy5RL+mS9G6GMhU4QA1iytMKAyvte1YzObA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609515;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Subject:Date:
	 Message-Id:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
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
	bh=BpisrWRABBwQyfIXkaGoSZ5nShiN2RHKeqXaUFYkEFQ=;
	b=08X6x1m2yIY69h+zFMOZimORM/KzWoA00+XbZZUg7INWxXIaOQc2sJl4GQijZ0W7rS/d
	 M/54CCmzLaRRJhZGWBD4DRwNBY7/27GSLFVW2h2VKGielxpL5Xs8Qy2sTqCIo8Wmu94dS
	 8JDk37mNpJSeOaUHdK16eIQGZnkD7mrAbS7Zi93gtnD/KJZS+PhMoDSVXw0jhnyc4V6qq
	 PWeZVDp1MPCL165GxEnsVqBsZ90X/O/j+jQYfLNtw94jq4UlSh7TU/zY7d6Nu9VuvQtOt
	 M3Ha9Haj3QudLqe1WcE+HtCfON14MR/56zQwrEVcVFxtv2TD5uLC5rnqZQ5we7S+nAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=fKRZG9up;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.41
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013041.outbound.protection.outlook.com [52.101.72.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51575606A32E;
	Fri, 18 Dec 2026 15:58:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51575606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=fKRZG9up
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lNuRJ92cnapbxHzJ4+lyw9VyL5JDLfReVQYBc5DojXYsTExFkaiStjx10YUz1JP9tgARzkfXg/cV9E+ff+Qq4l9/4DT2Xfb8I9vgcGFshY2RLp4klnWu2EyzCai1/dwPb1O32ENacn66AgWOF1Ui0tg7+LBKEKrOoWNJ5MuR8Dhz26H7eXZ/253tLjdgAfnsoHIq+if5rrc86Zs4g5do4P5UILGWWn67aCQycKKZyIvU7tKPxd7i16VDxLuu5eMJWXy0B+mlCsLOvVnYsUatOPU9xi59W2rF+nEhoNCTSQe4Nfm5lV+P6P9zpwipa5NWb9A2GFltsjM1/qyq607j9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BpisrWRABBwQyfIXkaGoSZ5nShiN2RHKeqXaUFYkEFQ=;
 b=v4p26YEwcFs4tybLqVfvB4pAkS5s75cRZVf0dR2Yg20VLkygzkDNmYycoYMCwqz5MTGmDAUiHlM3R0lNdsBC1cU+9Ht+NyeQ8d29FU+VQPygUcXnAD6hyOcD3mlnWn50ekw9oyevfo+WGkO8I/fZIuXQ120a++qyIv3vI19cKCd3jVmbTPZYZyCYZan8I3N6ylgLBOcCIW05yYaAto7GcIW8uVWng0Q6eB+Gu54W6PCoqv9VU2Y9ijHgbZLOcCGGSPgKjLwH1HjLfBn0OedLJQM6bAOU7g3Axzo0pw0/hxCqtqaJ+97ihmFbn/GMdw2ieFaSAVah2XYlyxL8Nqj8fw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BpisrWRABBwQyfIXkaGoSZ5nShiN2RHKeqXaUFYkEFQ=;
 b=fKRZG9upL+GzcS6ytMALOoFmvQHSPq6ojD96eVLzMxohNxASvQU73C2x3wnQaFgOmHNgy2KRxk/syWYd8Zs+t7E5y8V9Np0Ib/RrpufQF6y2PhHxyJn1Y2oBAKzJOYj4z+mtzgGZtokRKEswyUUrHFj7bHR0NivGQjTgqSrlnt9r9qPvreCs5xOJHplwyFP0C4av6Z2SJyrgKf6S9rEQ+mYEmPv5tAfGruIRV0qODeeoDe/gHJormENky4pn31sBUGhY2hJYXfp0CrFtahss5tZ/iSzVMuhVDu9N56ZLiliPkaGHd7Bf5dRSpacggHJYAWbCF8ZyEJqYDU+6cS+hxg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GV4PR04MB224488.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 15:58:30 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 15:58:30 +0000
From: Frank.Li@oss.nxp.com
Subject: [PATCH v2 0/4] dmaegnine: cleanup dma_chan::dev
Date: Fri, 18 Dec 2026 10:58:19 -0500
Message-Id: <20261218-clean_dma_chan_dev-v2-0-a34e6cb3656e@nxp.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIABtYJWsC/32NTQ6CMBBGr0JmbQ2tBAZX3MMQ0pZRaqQlLTYYw
 t2luHf58v28FQJ5QwGu2QqeognG2R3EKQM9SPsgZvqdQeSi5IJXTL9I2q4fZZfyrqfIkGNeqkr
 hRQnYh5Onu1mO01v74/BWT9JzekqNwYTZ+c9hjTz1/goiZzmrNepCYI2FxMYu01m7Edpt274b/
 cOExAAAAA==
X-Change-ID: 20261217-clean_dma_chan_dev-81806b7b83b2
To: Matt Porter <mporter@kernel.crashing.org>, 
 Alexandre Bounine <alex.bou9@gmail.com>, Jon Mason <jdmason@kudzu.us>, 
 Dave Jiang <dave.jiang@intel.com>, Allen Hubbe <allenbh@gmail.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>
Cc: linux-kernel@vger.kernel.org, ntb@lists.linux.dev, 
 dmaengine@vger.kernel.org, imx@lists.linux.dev, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797609504; l=1238;
 i=Frank.Li@nxp.com; s=20240130; h=from:subject:message-id;
 bh=6WnNlC3irstaTHEaSOfj0sEb7cBMoj3LEBoRp70BzdE=;
 b=vyxpwCYUJuWWLRkxpmAxJsIIG469MhJesJQv+Ie21rOmYj+akbFmOvCuVlhtMbXSFcG7h02+8
 O2NItiXgt/QDoa5yIH9nws2eJWPmi0W9wHuTkW57QaOnYVmZq5yY2ba
X-Developer-Key: i=Frank.Li@nxp.com; a=ed25519;
 pk=I0L1sDUfPxpAkRvPKy7MdauTuSENRq+DnA+G4qcS94Q=
X-ClientProxiedBy: PH7PR17CA0029.namprd17.prod.outlook.com
 (2603:10b6:510:323::23) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GV4PR04MB224488:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0a5e5372-9009-43c1-99f4-d60501444a7d
request-id: c798060a-d96e-4cf5-b01c-08df5d1fc2bb
X-MS-Office365-Filtering-Correlation-Id: c798060a-d96e-4cf5-b01c-08df5d1fc2bb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|19092799006|18002099003|10067099003|261102123227099003|261022105027099003|261026121527099003|261028144727099003|261026140227099003|261022115727099003|261022075727099003|261022113327099003|261021121427099003|261021135927099003|261021123027099003|261026130827099003|261021130227099003|261009221227099003|261009223027099003|56012099006|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	fiXYEdIIbxUYgk4g7ci4ukRZpLM5UI1KAxtP7NRjGrchexbEVc8RmBBwz2xAEUmrLdAODyHvIiPvTYLvTFnuTV1Yl/XvMNE/RlHboom6Ksa4ZmziPLymN8QPPDyhl+vwvuCxD8jukz3QpHrntZUAdy1Lf4tj619Q21dcjlprKrYVrCKP5Lgn1Cs8g1E8H/lx8URvtYvPjznphK3uPOsEGjnXvd+/6WIcUINBNv8dpdIVUUA59w9rZ72EfYOJ9aLh6fG81opYNZ1suTaCdkUvb5mxUE6jnbmB/7iMNs0twJ32q5CNGHLdFBPtECh4ObBryf4iJWEeikd2tHyMrKaCyCEMS0GxVGQKXn+XlImDj5ivMftCoeYu6mowDAJJIdAthujOy4xFWmDp/SiD/tySAnhnVScNS7QOaghTes25O1TotID9ONXZd0YWjWRTD6hxrpdZONqawHyNgx6QD5uO/CuNdCy7hV1s4bXfTgrFgovhy8c236Mpc8bS0CY4WgqNk/RPeSiJyXYzoD083m19RX1YD7x5JkPOZWD+m/goyBbn4nyhuIiWGmV+KsjYn7Pe7U28LQZ9wEQd4NUA++OrP1RjBQZOQthfOhE8IsxXRyOEuImrhHgctT/4nubxJqAT
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(19092799006)(18002099003)(10067099003)(261102123227099003)(261022105027099003)(261026121527099003)(261028144727099003)(261026140227099003)(261022115727099003)(261022075727099003)(261022113327099003)(261021121427099003)(261021135927099003)(261021123027099003)(261026130827099003)(261021130227099003)(261009221227099003)(261009223027099003)(56012099006)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?V2hFQnRjeTIyTmVGWjNGYlQwbmt3YlpETzE5bzlSNjV1Z2J3UnZScWdmQytV?=
 =?utf-8?B?U1lNdi9LRFR6bllvV2Viay9MSW54UDdHL0Q5cFFRdllsOUpER2IwSHNMZ3hG?=
 =?utf-8?B?bWdKek9LUEpXbGFVSDlocGJmNzhzaEh6R09KT21Lb2ZHWU92QndEZHVIbkhE?=
 =?utf-8?B?N3NEVDRJN3ZxQXNib2hoYmV2TmtzMDd4dzlxZWF5cGJWS2g0RHZEbzVCTElM?=
 =?utf-8?B?UUhtakl0emNPcHJhUTlrK0lvaUx1MTMzR2NPRSt5Tk5IQ1RzRTRwT3ZHQ2xr?=
 =?utf-8?B?USs2RDBuZmZ1ZzNMaU9YT0FmemxGQktObEJUbEJHcG5CWHJDUUM4b3NDYVVK?=
 =?utf-8?B?Z0ZtVDd0NzVZVm84SENOVC9NcmxIWnE2S3ZiVnJ4cHQvak5nVWhoQUF5YjQy?=
 =?utf-8?B?RW41ZnZPUk11VlBNWVhEcW5xeXBQV1FKOVR2MFlPZm43dHppVkw2V0tlWTZs?=
 =?utf-8?B?RWNBRExVOFdKRUp1Nm9nY25JUWRWOGMrMC9qK0JaYnBrc0gyK3RkZ1V6VWxL?=
 =?utf-8?B?NWxZT3EzZnZEUndnYnVQTVpoZmltUTVOWlVhR0p3UTlrVDFrcENCZnR6OWZW?=
 =?utf-8?B?VDNsVXZZNkg5Vzg2OEtKTzNsc0E4eEFGWDBGZk9YeEVjY080MFIyUEN3eVRJ?=
 =?utf-8?B?UUV3RDVvaFhxMTJOcjRONERzTnVlcEI0a2tIMUJoclNERUVDUk1rYU11YWR1?=
 =?utf-8?B?SEdIM0RoQmV6SlJoS3lPY1lpdTY3Vk9vRDVrblBvK1JpRk4vZTFtOHh6WkQ4?=
 =?utf-8?B?blZ5VEZ4eWg4V3R2N1lvQVNYZmlBT3ZHaTRxS2hzeUNudmJjUjdPeHRuZGxK?=
 =?utf-8?B?d2tnam1KNDdPcFhvalpsNkJYcWk5YVFJdzQvRm1jTFlhQ3hnODk3NmRyRUsz?=
 =?utf-8?B?SlI1eXpvckVUYUFZV1hhcE5XVWxlOHRyY1lrbnI5cUN6UUdnU3JpYklVMlV5?=
 =?utf-8?B?TzE1MUZaZmZoTzloU2NIa21RTldWOTlIY1NMUHlvWGNYeXUrR1Z1dkp0Q0Qv?=
 =?utf-8?B?SDJGQWNEcnZvbDBJMWdwQWFKZGV4T3l1TXlkNnN1eU5wU0g2Zm11Q3Zrangr?=
 =?utf-8?B?SkdZeGllTEI2WkpUSnVEaHo2TW5BZGdXdVpqK3k4UGF2eTlGZzQwcDhqenN6?=
 =?utf-8?B?OHZSazBOSzl0STZjTDRjc2JHTlIrclVwV1lLTDVWZlVSS0U5eW9sWG5zckRL?=
 =?utf-8?B?a2VxbEtwYkhqeEV4L09tWDEyU3E2RjNPUUVKR24zTHJjem0zZHZtK3pPMmIy?=
 =?utf-8?B?V3BsNjM2eHV6Z1VKd3FOTmhISEllNGd2ZW1FYWZTRmsycXlVREJUNWlvdjd5?=
 =?utf-8?B?SUc0cmFJaFBucEliVGtyTTNPYlE0MUFQSkpFZjNNT3laMEZiSlFVakRBWkxv?=
 =?utf-8?B?WEJLcWtQeUFjcHREcisyc0s4RGVNMFNWVHZNOThoZGN4VnM1Z0VOSVpmZUtU?=
 =?utf-8?B?d0Z3YWRLeWJiUnFqMzBRb3RqbktLeE1lOVkzVUlsQmYyOCtXeTAyS2J6Q3d2?=
 =?utf-8?B?UDEyekZsMWRkMkFodisyUEp1MHNJV1lzb2I3bms0Nm1oZDJwM1NxSmpZTlV5?=
 =?utf-8?B?aXowbHdOUm1OU1o1REhZOTIrMGYydE41eHB1c2tvQjlRZE1YR3hsbitjeCs0?=
 =?utf-8?B?Ry9UZ0x1QmtXbzN0c0NheVp2aUZ3bGtBVGl0NmhibnhLWU5wU0pjSGVRT0xt?=
 =?utf-8?B?a2s4SFl1RkhkYkNzTTIvWDdLblBKTHJaTTZDRVRRRjVBekF0eHBlRmpBbHh4?=
 =?utf-8?B?TmZSdGZOMDVOeStrRmFnRDd0aWRIWFRmS3Ivd25jdXNYYUdxUGc1bHEzVkF4?=
 =?utf-8?B?QlBsTXdkMlRreVpEMUEzcmVQd0xxVEd5ZkdCSS9mVHNJR2ptdU9VM2d4MEh5?=
 =?utf-8?B?WGFxWWphYnpKWHBFWEJXbitLaDBYZUJNQmF4dzBQam4vVmI5cFJPWWgrMEY5?=
 =?utf-8?B?dUZ6TmErcklNUjY2bk8vanFkK251VC9STWdJUGVkc2NoQitVVW5raWgvaEUv?=
 =?utf-8?B?UWc1NGNFSFVNRlZxK0lNeFk1ZHdsUXVjVVFOa09IWVhQM1RyMkF1cG01cGR4?=
 =?utf-8?B?TnA0UGErcWhNU04vekpjWHJWTGRNQjRoYzhGdnRybFRzaGF1UHE1cWdlUENB?=
 =?utf-8?B?clM2NXhWRWxVeCtrQmRSbmVMUDd2NFdPallBV2g0V2NQbmV2YVFrdzVnZDJs?=
 =?utf-8?B?SlJZaFV4Y0tmQXZISWVaREZDWUthQ3hCR2thb3ArWGdpaEoxWkIwWVRNc3Jr?=
 =?utf-8?B?RlY3RzZFWFNENndOR1NnZEQrRkNSYklTQVpBOG9YNUhzbzdzQzM1bDN4ZGRT?=
 =?utf-8?B?Qjk2SHd4MkNlUGt1S3NTZmphbHc0N3FXa3JxZlBsRDFWcHBSa2hQVTd0Rzd5?=
 =?utf-8?Q?9n2NaBtuHoj+lQRqZZ5zZGKT3e/wQ82kqJRJG?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c798060a-d96e-4cf5-b01c-08df5d1fc2bb
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 15:58:30.4418
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wdKrkzqf+9G0YFVZ8i1mV1mfSdvXbUBIojNLwsT2WYxfjYov7/rqT2wAAZMY9vm6lLYl1xrJQB23aVNdCqmVtDrMXvptkisrj4bY3Sklom5erf4khd2LQwDEfxKqMySI
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR04MB224488

Since commit 6ad1b49cc30d ("dmaengine: add union chan_dev for
dma_chan::dev for clarity"), 'dev' is being renamed to 'chan_dev', but
code outside drivers/dma still uses 'dev'.

Cleanup last dma_chan::dev users, which out of dmaengine tree.

then remove dma_chan::dev. Pass allyesconfig

Signed-off-by: Frank Li <Frank.Li@nxp.com>
---
Changes in v2:
- Add ioat's change (sashiko)
- Link to v1: https://patch.msgid.link/20261217-clean_dma_chan_dev-v1-0-9c8c428984a8@nxp.com

---
Frank Li (4):
      rapidio: use dmaengine_chan_dev() and dma_chan_name() APIs
      NTB: ntb_transport: use dmaengine_chan_dev() API
      dmaengine: ioat: use dmaengine_chan_dev() APIs
      dmaengine: remove struct dma_chan::dev

 drivers/dma/ioat/sysfs.c                 |  2 +-
 drivers/ntb/ntb_transport.c              |  2 +-
 drivers/rapidio/devices/rio_mport_cdev.c |  2 +-
 drivers/rapidio/devices/tsi721_dma.c     | 60 ++++++++++++++++----------------
 include/linux/dmaengine.h                | 10 ++----
 5 files changed, 35 insertions(+), 41 deletions(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261217-clean_dma_chan_dev-81806b7b83b2

Best regards,
--  
Frank Li <Frank.Li@nxp.com>

