Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797011409;
	b=CD4qUFEdg2xjVTEVKgoH//sosTK9SKIoIMt7VQ4gFg4EoJvVmlrdbV4G6/fusFVFDViy
	 fMF9isA+Dpzrged+oYoL3ILWknBdjOWwsKLtGVd1jPD6Zj2AnTOBybpwqeQAnFWMm+4W6
	 qJH3c/0NWYVMBc3BC3Ahvt2CS9dtS1EYA1vXEXN1lk0ErKvk1i1HE6UhxI79XTkf0B/EK
	 yb2NA4NPSDhp0s5ItnWjthoYFG7npeClqlZymw/H5PIcO5wuyGjIE7lWK+W+16SemR/5X
	 Uj2rJWj1HgtGu6bFkMrMue+m1lMwGTeCWsEBlUZok2VODwQrrLiEXXEwOfkp+pBDTyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011409;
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
	bh=XMj71aMIQcvbnDpj0kqUTytxm5tByyN96QjGxesJxkg=;
	b=qHs+IUupMtOybAkRsZcBANXDlkn0GiIrTot+4GFM/0gHp9nRDpkG60DAhtnO9Ch4dEvD
	 kEUVNsZdM/mpc4J2ewbOh3mJwpjI/9t0KT6KNMxkGZmnhFwPs1SnoivWXUFd6Z3/LBYQf
	 qqp8RzyoRThHuzwEVbVptV7xuvONnjoaSybpOavSTQ9xyfGW+XHBmCNrGgdnXKie8LZJO
	 UzL0qm9WwZEf21X+xAKvcveyqqbs2sTPtUMaE1lH4HlSh2J0OMD5cNYNsZ/PVY9KnKQnt
	 ArRo73O1MIvytC+FO62JrtBY1/uzt2zQdW9GftY416QDwNgzsa3nCVkuzptxuzjSFHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=kC8iThK6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.46
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011046.outbound.protection.outlook.com [52.101.65.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D792606A325
	for <ntb@lists.linux.dev>; Fri, 11 Dec 2026 17:50:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D792606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=kC8iThK6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=by/YkuIrpjX3JD6Ye4qqiIrMmUQ8D+vwO55Qh2AGjIWE2kJlI2Z1hACzaAZn/O1it9eseCULG86KJtu1zHrf9hW89HvWnzCMTnYtRynj/wEBB9ULokrHiL4GhUbYAW5G3OR1I3uEtWAi7C663Kqa9rvgIKFttHay/3MDee2WiRvY4vRJVDrYmj+WSvSFcdIqdhTWSgmXWw9PE80WdgE1VKgKoOir2thw5ru95UQ/BsxED2mznrzKXGcnCJSqyVfnacNyzsWctpTMfmpLS5v6VxO79LzC0vVnnHmwI3+Aq4b/D+FuB3by1R2I5nW6unbNGngQmIg2q5oDX4Vm//Bo7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XMj71aMIQcvbnDpj0kqUTytxm5tByyN96QjGxesJxkg=;
 b=FBYMh3WbppNpVPnSktpL1s/DuELrTq74NxNN39ZS6o0igyjXqvdl4eZcnak1fhL42TEZEEAUk+kx2XRVCQQMvNmyewuzsiT+70MoTS1vSe3MzK/WPPsWiD0g6Pukb7w2Xyh7HKHYabZNcJp8hYfxF6g1SrGUkKMrFrMeTZ/on+3YWTTHBRf3cBIHUmoRAIfOyvGnnDYjr+Yw/Rtft3unSQmVO2Jvoy4ZA4xktUeLDIwIiihfCoiKzjqnOT4zMkc2K9N1DSCJzvB/t65lsBN9V8GECkHG/5VZ9zKSTOSAC9kEGRa+aZbof3ak0zq1uAVf8Kzy4PaJFqoDD3s/chyUwQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XMj71aMIQcvbnDpj0kqUTytxm5tByyN96QjGxesJxkg=;
 b=kC8iThK6trnEIBv/hXAKK+ORf3byMc/NoruoGJ2iJOwNk2p9DZmEuXyk+Vk7/pB2kNeHK4y94biGCEcs0s/CmKdZXJY60kJAqysTntsRkxLdtgjGXwDfpN1fWkuvf/sDPc+PdJw/Arls7IhCREs6v1cZVQqYEiXkLB7CxJoiIyg6ExvHooiyXw0rmtVYoFeuPEikeQRZGevC4HxWH+dSObr+3ePGMntyAHYEktHuX1nKVdcmGeLU40ShqAOoefY4k5zfvlksHwruYUytJJrBv/4ANk5sL5nEjh21A4/D6Ix+bsZNNYnOg3s4GzXBHzbTMJE4W+I/yIQXdDUB2vYJ/A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PR3PR04MB7483.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 17:50:04 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 17:50:04 +0000
Date: Fri, 11 Dec 2026 11:49:53 -0600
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
Subject: Re: [PATCH 02/12] PCI: endpoint: pci-epf-vntb: Prevent integer
 overflow in scratchpad BAR allocation
Message-ID: <axw3wf9np1W3lgYm@SMW015318>
References: <20261211162734.32596-1-lee@kernel.org>
 <20261211162734.32596-3-lee@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211162734.32596-3-lee@kernel.org>
X-ClientProxiedBy: PH7P220CA0071.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:32c::33) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PR3PR04MB7483:EE_
X-MS-PublicTrafficType: Email
client-request-id: 00221828-b137-42b7-9937-672850f4f6e6
request-id: 73692c62-5c65-48c5-8c5b-08df57af2fc3
X-MS-Office365-Filtering-Correlation-Id: 73692c62-5c65-48c5-8c5b-08df57af2fc3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|19092799006|7416014|376014|22082099003|18002099003|10067099003|56012099006|261022105027099003|261028144727099003|261102123227099003|261021121427099003|261026140227099003|261021123027099003|261009223027099003|6133799003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	eCLwCUCHQta52xBtsgUwH+Aw0WeCnPtyv3Z/J7GRp4L42pMFf60luMJAoo+zi0KJ0/Akrx/mHhC2w02XRNWqGe+afaw+haYbnyekSW8c5if7cBgjqWlT2+PLNRQkqqTeARDeQadWgPEGeu3rUebSXz4AtvXaR8znD1L85Kjiz+WbU1KKBCnYwgMlZ5ZEWk7srbadf73C/3B/UGnmR7Xg6ElpNCvh1uxNd+EkPs/EGX2QRyJYWGw7GREFKeH502HissOiTHF3+/IYkxQYNPaHGgSfPpqgNToIX9C3kN5ps1ghgOdZtLFYXvShhMM0OmcbK1JyI6EnL0m+rT++83nltvKWRhRF3IWQhz5/yF5rWA7IWS111QmwTJVrDyWr9d7cxqoyY9mSZZ4frm6UtD/R6v4pcRZ2kpTRdKs0a1L0XDxjT5BucG6KhfsVypb6Zr74i1jWo/90rIJBgB7RSzD0ZrJlx1zfGbiN3bgBy0zhws2aMmdXZIOe0fV63zGkh1WyW09a8katNPgUpsnAiWYXKNI3EvVgvwH4b4TBBTpTwr9Z9azJ8Nhmk2kvwA25V35YVsFc9o5VGo/a1ZRuG+jNjFAlzM15xaeQzN/78cHxhQc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(19092799006)(7416014)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261022105027099003)(261028144727099003)(261102123227099003)(261021121427099003)(261026140227099003)(261021123027099003)(261009223027099003)(6133799003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?VHLGEmrWBYRLqMCT22FPESdQcvV+moDpXlTv93wgSgo5cKUaqDVwzUPaDOzI?=
 =?us-ascii?Q?+ZYyY2/VCMaPqvOfZOy5Yn+orMhdetVAoI6OsWsXFPubRPRHlWXj3uTbPr/J?=
 =?us-ascii?Q?auR5PxoauoAm4HzYGjAveLRmKP42/BVzVNUDPoXtsgb5ZeX6feDKpVbfvQpk?=
 =?us-ascii?Q?l0QBsJbTQMi7n6V2d1KubjBtUBfTh24PlVHz+YjXgvCJ2aa7PIMs/reZOeU2?=
 =?us-ascii?Q?Tile8wwEANcHX3ESnsbqpn7EyrNA/GHYe7cFI8xhPAX97O5rPNmTUnEAluF2?=
 =?us-ascii?Q?9mYcOoFkSPlsmQV4E6UfFpsjoCzUMEPuewRL0Fm1x52r+SGY7GmnqAMbvtUG?=
 =?us-ascii?Q?06r+mg0RFNprS0LzwA7PO0VOi2t5IB0w+FdrAvU0OdTRAhpDTCOIkfulpr8z?=
 =?us-ascii?Q?EclXCc9SBqqceXfAjF7COBJYzluffh/OxZIkNin608iAnNRyloWX5QTqaL5v?=
 =?us-ascii?Q?7No3pa6OAKOgop8jnqjzbyo9n5J05LiHLEqvI/oEDcdrkeFYHFrU89QKPGvf?=
 =?us-ascii?Q?nBpHaQiixeEJLnmKn8uHikHg+ylCJ/pOTts6OsD0yZoTsGu1iABhwJXAsNzC?=
 =?us-ascii?Q?ePg1X+XS610tvPR81o2S6KqvHLFIX0YhQGtX7AaVuryJUCsvuIwbpY4m05BB?=
 =?us-ascii?Q?B/QajIFXg2H8MPAcGF5YDvlKg1tW6NqwWhHF6bFpHqCcdas/L4h5CTM0rOFr?=
 =?us-ascii?Q?4xOc48/eAL4KTDL3ql60vBvb9G+Ys4cneWnsqgeF9NCTb7Lsz/e4uEhpNR9J?=
 =?us-ascii?Q?wapnkaN3LW09CL3Ahu86xPOv8zN2kFIkWWmoVslBpdZYUvh/fcDWQ9Z3uDWP?=
 =?us-ascii?Q?6hKxLn8QY9UJBNiYqd6DwukVGdmXW4kAcGoxAaH20nZYyElhcDYyqwEqKUHF?=
 =?us-ascii?Q?PhFXveBIC+zGLv7pojVGk+p3HvagNuC8kSpLGTGaEkZwNQ+jdTLcxlqs6oyu?=
 =?us-ascii?Q?TCx7FWvh5BD8zZvJ2VegpAeNqwJlRm1Y7YFepsjSoCx64ACCOcG708T1QVmj?=
 =?us-ascii?Q?jGFZ4uO37PyEYM4GXOa5/vw/cuu+blECmDjLQc5c+FNgS3x+WpCxFng5Qal3?=
 =?us-ascii?Q?6UdBPJrz5CGIBIREIZUizPIEfDUPRn78cO9kcU0aYKyguJWk8pqqhJXckNcP?=
 =?us-ascii?Q?H6LFCoNYHpCxqXASjcld16KSuX7NOYb1DQ+mTCteeiCim5+WcoE2Ckvfq2aj?=
 =?us-ascii?Q?kVvw23eR6Zb9FBQKWBELqA5cOHidCKena0XxupBmQIxFmQfHnnAgODfxOVlE?=
 =?us-ascii?Q?a0JvH/YF8ssH3yg22QjdkvhGsbL4dJK2Fy2UtSnV/yqSGqdjWMEjxIUT/V5f?=
 =?us-ascii?Q?04re8sOJLAc6705Eu6aGW4NW523CiBh0VZ54QwN+rZdPb17yLNfzsMp4UHnT?=
 =?us-ascii?Q?ZKazIdZaSEEP+xIWDVqJ8lvFi4dtEroxmwy0K2hjePZfu3ooDKdj56V4URjb?=
 =?us-ascii?Q?R5Sthbw7ll2zjExQC9W9GAkmlqt98w+Wm6ig9EfukBg0lvXUkuHRuG0Un5jK?=
 =?us-ascii?Q?7JCOpIvNpzhhq2NIUs8XpU+Tmu2S9P64PFYkDNZpll1xGlTw8gsTcI2rY2FZ?=
 =?us-ascii?Q?Fr6GcAd9pI4nQN57SurmsNjanV+4inonkspAEFAEOOA92V1pPVKO+nM9KpIa?=
 =?us-ascii?Q?hEooSP3aJvhYxXccqPs+B+EqqnFnH1FFNOWZBptcu7iOTf23AbNucS78RZiO?=
 =?us-ascii?Q?yM+7nNYqOrtLPm/cxyr4rHaNR4sGMNlx6HcpjCG7/xQhDflJE+C8xfUeNcpl?=
 =?us-ascii?Q?ylxs+DA2JVGdWx3L5aZia+XeBWwi60quTEegAkbmUNWVq+mlk5bZ?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 73692c62-5c65-48c5-8c5b-08df57af2fc3
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 17:50:04.4173
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: z4AY3z1of8m+YZ1u1zIrgnksaRNLmf0bpJzUBBWCOGXUnD4a/ZerBBAFu76QxO36CJ1gYPA177Y9SgLCHBhdWVxX0CmQ2zuDym82X/Nzk1Y3eMCG8bkSJjygpLTYFS1X
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PR3PR04MB7483

On Fri, Dec 11, 2026 at 04:26:11PM +0000, Lee Jones wrote:
> epf_ntb_config_spad_bar_alloc() multiplies spad_count by 2 * sizeof(u32)
> and adds ctrl_size in 32-bit arithmetic without checking for overflow.
> A large configfs spad_count can wrap to a small allocation, causing
> subsequent writes to overflow the allocated BAR buffer.
>
> Use check_mul_overflow() and check_add_overflow() before calling
> pci_epf_alloc_space().
>
> Fixes: e35f56bb0330 ("PCI: endpoint: Support NTB transfer between RC and EP")
> Closes: https://sashiko.dev/#/bug/linux-4dcc4284-e8d4-4cbe-bff2-51af7d50e6b3
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/pci/endpoint/functions/pci-epf-vntb.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/pci/endpoint/functions/pci-epf-vntb.c b/drivers/pci/endpoint/functions/pci-epf-vntb.c
> index 5625a48b1a3a..0e07615325f6 100644
> --- a/drivers/pci/endpoint/functions/pci-epf-vntb.c
> +++ b/drivers/pci/endpoint/functions/pci-epf-vntb.c
> @@ -513,7 +513,7 @@ static int epf_ntb_config_spad_bar_alloc(struct epf_ntb *ntb)
>  	u32 spad_size, ctrl_size;
>  	struct pci_epf *epf = ntb->epf;
>  	struct device *dev = &epf->dev;
> -	u32 spad_count;
> +	u32 spad_count, total_size;
>  	void *base;
>  	int i;
>  	const struct pci_epc_features *epc_features = pci_epc_get_features(epf->epc,
> @@ -529,9 +529,11 @@ static int epf_ntb_config_spad_bar_alloc(struct epf_ntb *ntb)
>  			    ntb->db_count * PCI_MSIX_ENTRY_SIZE +
>  			    BITS_TO_U64(ntb->db_count) * sizeof(u64);
>  	}
> -	spad_size = 2 * spad_count * sizeof(u32);
> +	if (check_mul_overflow(spad_count, (u32)(2 * sizeof(u32)), &spad_size) ||
> +	    check_add_overflow(ctrl_size, spad_size, &total_size))
> +		return -EOVERFLOW;
>
> -	base = pci_epf_alloc_space(epf, ctrl_size + spad_size,
> +	base = pci_epf_alloc_space(epf, total_size,
>  				   barno, epc_features, 0);
>  	if (!base) {
>  		dev_err(dev, "Config/Status/SPAD alloc region fail\n");
> --
> 2.56.1.987.g2ec0ab4260-goog
>
