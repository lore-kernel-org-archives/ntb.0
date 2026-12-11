Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797011318;
	b=2FCpszNM1kURvxX4nbQf1xsFltE4d8D+cPDoQi9OoqdLmLbX+LZduYRmgAN0oZmbpIAU
	 71Bah/75bu8sSBoq6KfxX4hCbmolk3Te5+Jb5f4l6ifXjx/EIypFJPZJ/njxW3calS8xy
	 1BVteGJ0msdz8RJ7QgWv07vANi9qqn0oowT2pLpSeGR97LFIIgsSvS6+QrWambeHJ9D2o
	 lie2nr1FvLpU3QfvorUFgbz7NzYalDwB+W+sDgb3qbcBw0sMU3DUR3HeMT1VVpbeUwXTR
	 A6TflA5RPwvgnbdU21KkgieDDEqmTLUoEgFzc902RggRL6LvQyfs/a3Ab8aaQY1bD7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011318;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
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
	bh=A0euMLUcoxM7bBC5+vATJRgNB31O9DJnaMRhPHZbmg8=;
	b=oNkxcHp29U9lfJdcRolpMqIr5MaxiP8K5s3dtZFif95HhesViDkIhW0O2La6vXIOMIsP
	 A2/VgQZi/4ierAAtE8l/L67idTUURWY0xf30/VsApITuHXH1+hO5NWx3GYcVvPl8zQR6A
	 SYXBrO4cxgwGEiy4/xVVwbCYe6setA0Iw6K5gx4obNyZP1ldkJExbxRebq90vgvCv2CqU
	 SKOA7AdoeUH3YWCOalVRnl9IYFXH2BmT0zEXj38TtL2ko98khPW9bZgOimGpf0h+8IeTL
	 4sLq3/aWCPRzItyZGEQwcn54o1yyXZNoy5X1N4nCQBn2hpDDSWHzM/fL0WUtXg1rYLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=L5CiAEVW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.33
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013033.outbound.protection.outlook.com [52.101.83.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA4CB606A31D
	for <ntb@lists.linux.dev>; Fri, 11 Dec 2026 17:48:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA4CB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=L5CiAEVW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zMZZpcH1eK/HDwGoePpj79UGiQbEYSIppTmYLVkNrR/x0FLQmBYgJoY17aF85Fg3wm5nUcNSXExWnEpaQiA/hGg4WpUJW982HKG9omHWlI7KGi2eDBPsRxu8UeUcjoYIwsroVCYufuIlFHYI50+CDoCN5zhAaGfEO1tFQ7IMeo4Qd48yMYVnNZFYrhRwA3PGU/dpMD9FchXh528EGC74wNxoPTvdkxxpOhtvYLzXXVwidFD8gh77AjRMRwd67Hk+BAG5TDjaZkXYh0Fe7vFkWiQsBv4FB5LcppgJKVBpoEYKPmuYy1SLntOFwyQx+KauwDB9xTNzS7QnaW8g9eyB/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=A0euMLUcoxM7bBC5+vATJRgNB31O9DJnaMRhPHZbmg8=;
 b=StXrtf5DE5BnDus2MF0FLpygbps62qdZBJIlQ66l8l9hI719uoOMoM9XjsDGUJHmsP6HoJ/VPOKFCnOX7gQfAu2EgwCrdCgCJMYwNmpC8dJovynP4bQBc7sqksav2GkeN7kJYPuOns1pg8IXKc5fdWqAuxV9dRqtJMu08VsxOIaM8/SAshHtEynlVHs5TLLOT32IwCxYXOZNnDLZtz3xRbcxXPBSp9Im4M9d6eVENT9HyuyAifQyo/sAuaHC3FXCkioT/ZeAbkKSPiiBK9fPjeWVFnXDdZTKH5HNgjWnCzXm99CXK28BvNrRH85HNjA+DaAh52RIfKH1o8aKf03LBQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=A0euMLUcoxM7bBC5+vATJRgNB31O9DJnaMRhPHZbmg8=;
 b=L5CiAEVWdtO3hUo1lj793K+ZW2IlUXOc+6A4pCI1aMdCcQFSgKrDEtKr6kEAvYOn9tPVVJ2W0tWn6gxM2iB5kVadJctNFWfPC7MwIAhGf6neVVzxUbA6afGW1uH+bDBBy/v8VYAkKwvohV+3dYoLzA+PoqEE6ZQEmy8HUyQAxQihZeLw34AyteXQbzdqzPb79/WbY1vKGXMdNjIdqGEhjljsPq0LyMCUha4LmUEuOa/ZUFYZEU0NqvEeVPDWFs4Hn4RnoH59SfgzAHtrXGKZfwmaLz3xENrAMwlo8H9KogBynxgGWOAJPjCRkgzR+qIZmxcIoRNK4aCVcKif65FuBQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GV4PR04MB11403.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 17:48:32 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 17:48:32 +0000
Date: Fri, 11 Dec 2026 11:48:23 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Lee Jones <lee@kernel.org>
Cc: Jon Mason <jdmason@kudzu.us>, Dave Jiang <dave.jiang@intel.com>,
	Allen Hubbe <allenbh@gmail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Kishon Vijay Abraham I <kishon@kernel.org>,
	Frank Li <Frank.Li@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
	Koichiro Den <den@valinux.co.jp>, ntb@lists.linux.dev,
	linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 01/12] PCI: endpoint: pci-epf-vntb: Cache spad_offset in
 epf_ntb and bounds-check scratchpad index
Message-ID: <axw3Z4ib4w7TWWXC@SMW015318>
References: <20261211162734.32596-1-lee@kernel.org>
 <20261211162734.32596-2-lee@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211162734.32596-2-lee@kernel.org>
X-ClientProxiedBy: CPH2EPF0000013B.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::60b) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GV4PR04MB11403:EE_
X-MS-PublicTrafficType: Email
client-request-id: 27464237-9b25-45f3-a840-75fd3d87f2d2
request-id: 6cc8dc83-6869-4917-d779-08df57aef8b8
X-MS-Office365-Filtering-Correlation-Id: 6cc8dc83-6869-4917-d779-08df57aef8b8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|366016|19092799006|23010399003|376014|11063799006|4143699003|6133799003|261009223027099003|18002099003|22082099003|56012099006|261102123227099003|261026140227099003|10067099003|261026121527099003|261021123027099003|261021121427099003|261022105027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	2kSK5TGNh40ikYd4VT5NZqRiBuM4r5jx7ZUpM6bFgQA9aC7j+nZlGAoiA5czQe3TRQMw+0FNcTfQcyxgSfYAt867Nqz/nejidLUHO6szULWbVxZLdUbmsvyLQqIIeRFBtPpz3XSrGG6pdEB5UmBBB6WIR1SounQ5JJ/aZDm/4aAcy9L3EP2/QsymregUR5lPXAijzYjbAAZ394Mpfn878l+dKyFkOv5+dREi2aWgzdxyUhpRjqIXU1vaiAm3tSG0TdG1+geKpErvZB2JHypszs5gHrbKfxWV+Ga06gljYLc4M/CJwOxEmFMJXunugbJyxxOSSKWNVmdmc+LPDl+0ON69VNGvT6Lx8++sgI0wubPlaLpPJTVGJ/Vtj/gxp7As6jQf0XK5mFsyxrGeM2i4fll8u+MTE0t7S3TTXzjba0VYiW/d14vSPI0NlU7B9zOTC1huR8UTVYNfML9E+zhho6BzY+Nr/wt7r6tzj+PAaJbyXIB9nwcIIdHi9VhB8ysjjYaunLqRkVGWiAjDDjOLGREEGztVU6NoBOvWFzQq6W5DP+Lem68AOmIhk53rKsGQYTZ6hUomY5uSfJ4G2mbMyOuhs0zx+cGYljJOD4rJu0o=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(366016)(19092799006)(23010399003)(376014)(11063799006)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261026140227099003)(10067099003)(261026121527099003)(261021123027099003)(261021121427099003)(261022105027099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?5OqNL3TCuKv1tp2Y0r0/PASUiviO42qw1fWarmnHmMPATlcjs7Jcs1jexoTd?=
 =?us-ascii?Q?cY+vADnd4V+pgXGwUGuGrwyStJ18/TfoR+rgmT68mmJLaI0YCWezhtzPh1dG?=
 =?us-ascii?Q?/Asham9fDpwP95aQsclm6mRscCAhopf8+IMJAtwjrSuIlyF0HS6lFh0HR8dF?=
 =?us-ascii?Q?9hEumhVbghYe8pCLk74azr/O4CfNU2rhANvV9nz7uu3rVRoWdlVTUnFck2P+?=
 =?us-ascii?Q?o7Indob/7c4ajOEHhG/Sz5pPjPBFOhaG1obMiRuNC846XmkLaE0DSyz31xGs?=
 =?us-ascii?Q?tIVqbCkLYTkyNWsU/HkynR/ViaROZutUhasI4hRUgeo3HSt/27rPkprXSq/r?=
 =?us-ascii?Q?VsEHb4ON6O8ntvjPLJpGZkDbqY4hxlmz2VEwPUB65mt2u0q9JTvHHTUaHIuB?=
 =?us-ascii?Q?L9J56IdH+epVcNit7wYfvNjzrupG8hA2Yn5pi9F4f2E4XX43atcVLmOrADWY?=
 =?us-ascii?Q?4G0xE6ngzLvPfp63y2MjefyTnJ8yzD1X7Fvjyl9V7K5n7VDMIeMcV0s26bk1?=
 =?us-ascii?Q?6Itp0U9AJhY1aSnQcl6rqSxR1Ha2BNepl1irN4w3lACRWu19dtVqwtf7MZ8J?=
 =?us-ascii?Q?Q8/kB7AqL7h2IOERp2nACuHS/I0RTy2SaX2W8BqNQ/OCYg3YdjvlR/iK+j8f?=
 =?us-ascii?Q?xljEwWxsrJC0uIWT6sj3s+UyTakn/pvEFjr3kbW6H4A059FnpieoDuXdG7ua?=
 =?us-ascii?Q?SXKSG9eB+1XU6nIb7W5ZfAbpMC/+w1/MDkUAmyNndaxi+x+yOYqEXwWy+7D1?=
 =?us-ascii?Q?urf43CLvsxXTJb+FLM75e73DaJyvBzfqaH1TTVd/Tw8Ci5xv+WrIjim64nI4?=
 =?us-ascii?Q?mB8Es+ATf0GJJWEU9AgHzciREdHGA98bCw3TBItZw9sdUNFyoSdIBtY49TMh?=
 =?us-ascii?Q?KVGRflejE6I0yPFlsmLMG3Bc0t2CyDICiJ+869ksUSuw61Hn5wrhGKUGGYRf?=
 =?us-ascii?Q?daQaa74572P0DU3ijY8n5MGj/Inp+4SJlDNvqLXzFKnAMNb0y4B+N68ayAqH?=
 =?us-ascii?Q?RgIw8w35nEfBkIx2uNCkj0siiWmWuDOtGL+ShXpxdcjZ9wi654UvifyKX8QN?=
 =?us-ascii?Q?y3xO7cNXTM6RSRtDow2zuiVW01dfvw3v0umNIKuK0F0s6Vg8YdpXbgl3PajA?=
 =?us-ascii?Q?dFCg7hRKJbo9wfm4ZrBpAFSv8IpmanRNcYZTCw42xJE3TWkPZoyGcvixigrj?=
 =?us-ascii?Q?rQUHX7ZQF6mk5rLvDDUas1sAjqM70b+Ky4BbfBUTvxUGAeAFyO02jP8AGTZ1?=
 =?us-ascii?Q?w8GSqrNPPBq6UtTheiJH3D1w3WLv3GbvFm+tVTtkEwj0kvi2c8SrUP8/Ge0b?=
 =?us-ascii?Q?WCeT6gPdzA6QNYq2GlZxJrsfwZ8TzIMJ4WoR07oG50BcLrpH4T/Ddn8oCZ+P?=
 =?us-ascii?Q?gdMBC0fS/RbcmTRj3UjeiRA+Kb4OBDZSkAisrjTaqERkBE6DWLHDWKUi64cp?=
 =?us-ascii?Q?di9QWifLfIiF0sSzXzzfSFJmwTMZXgs+oEw5w9ZqqkiLeYX5SbvnFo05/EXI?=
 =?us-ascii?Q?RmFBvrrUjBmlq2H829lSOYX93LTa+PdR8aXCF1PIvAA5LCWHdlSq4Rum/0IQ?=
 =?us-ascii?Q?tYkXJCgO1osu3jvjKeTElIbWCfKZVaD3KQ4l62RxDWS7/lkWciK3YVKGzRkP?=
 =?us-ascii?Q?IBSXXFje0vv7hF9UhaRUGqVaOiCtLGAbxWooyA6xpVpbf8RRK0h4i79e2lr8?=
 =?us-ascii?Q?1tjruUKCRFmqI4wEG+kU5O8Zrki0lnu3jpYLL4C6jMoeYagnVE4w83y/rtjY?=
 =?us-ascii?Q?TzfGyXrr84ZJlS5Tsq/8yz3O8JfL6MECydUkDAy+Y0iEUIP6edEU?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6cc8dc83-6869-4917-d779-08df57aef8b8
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 17:48:32.0925
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sb215RVoKO54ynsc6RQARQ9chraAuSDmD5ygkQjvyfoOG7/k/2ltOz7kivKPHLd8m04KunVsdD/yMrACkGmLOGenejjI5PYvWOkjsZPkwAZUq78AcGhY5HRrBRKWl1KD
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR04MB11403

On Fri, Dec 11, 2026 at 04:26:10PM +0000, Lee Jones wrote:
> The vntb scratchpad accessors read spad_offset and spad_count back from
> the host-writable BAR control structure ntb->reg and do not validate
> idx against spad_count.  A malicious or buggy host can corrupt
> spad_offset or spad_count to trigger out-of-bounds MMIO reads and
> writes in the endpoint kernel.
>
> Store spad_offset in kernel-private struct epf_ntb alongside
> spad_count, read both values from ntb instead of ntb->reg, and validate
> idx against ntb->spad_count.
>
> Fixes: e35f56bb0330 ("PCI: endpoint: Support NTB transfer between RC and EP")
> Closes: https://sashiko.dev/#/bug/linux-61194199-b0b2-45ef-945c-7fb07017d4d8
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  drivers/pci/endpoint/functions/pci-epf-vntb.c | 35 ++++++++++++-------
>  1 file changed, 22 insertions(+), 13 deletions(-)
>
> diff --git a/drivers/pci/endpoint/functions/pci-epf-vntb.c b/drivers/pci/endpoint/functions/pci-epf-vntb.c
> index 1c34aae52fdb..5625a48b1a3a 100644
> --- a/drivers/pci/endpoint/functions/pci-epf-vntb.c
> +++ b/drivers/pci/endpoint/functions/pci-epf-vntb.c
> @@ -160,6 +160,7 @@ struct epf_ntb {
>  	 */
>  	bool msi_doorbell;
>  	u32 spad_size;
> +	u32 spad_offset;
>  	u32 msix_table_offset;
>
>  	enum pci_barno epf_ntb_bar[VNTB_BAR_NUM];
> @@ -541,6 +542,7 @@ static int epf_ntb_config_spad_bar_alloc(struct epf_ntb *ntb)
>
>  	ctrl = ntb->reg;
>  	ctrl->spad_offset = ctrl_size;
> +	ntb->spad_offset = ctrl_size;
>
>  	ctrl->spad_count = spad_count;
>  	ctrl->num_mws = ntb->num_mws;
> @@ -1565,21 +1567,26 @@ static int vntb_epf_link_enable(struct ntb_dev *ntb,
>  static u32 vntb_epf_spad_read(struct ntb_dev *ndev, int idx)
>  {
>  	struct epf_ntb *ntb = ntb_ndev(ndev);
> -	int off = ntb->reg->spad_offset, ct = ntb->reg->spad_count * sizeof(u32);
> -	u32 val;
> +	u32 off = ntb->spad_offset;
> +	size_t ct = (size_t)ntb->spad_count * sizeof(u32);
>  	void __iomem *base = (void __iomem *)ntb->reg;
>
> -	val = readl(base + off + ct + idx * sizeof(u32));
> -	return val;
> +	if (idx < 0 || idx >= ntb->spad_count)
> +		return 0;
> +

spad_count already exist, use seperate patch to fix check idx.

Frank

