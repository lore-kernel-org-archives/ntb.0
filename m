Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797270200;
	b=zOumoaEdBPjh0gD2a1FuQsqab6pI1p+5O5Z2EXfO/G9ri0gsnQKHd7B6TerE5L/HPSTZ
	 z7NkuMde1GMqacVQEtU3M1qJiCrwHhnphmy8T5Q/MSY09ChVOv19FXQfWwVY12k1sk2y2
	 oKE0nAD3knZmBcha5J9QazGUcTAeqNr9/L4eOa7tjRk+rkn/Sd7pPYjI+rFWc75FLdv84
	 Ek10ju9FgYB00Rs6c1WW8rQdVgRPP1a54oIGwZUc1nsSQu9rwkqjlnaitXvrOtvXYLMtj
	 MLwvLns0o0ka3fjtqaxvnnSF6ugi9ggwh+LjFKElnGiP1yNKkxBYrsdiazb+ZFkvFig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270200;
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
	bh=uqzS2vMHMHRvaM3Cxkk2RYdUJaDQC8Uxvmdr5CcLPzs=;
	b=Ijhn2XbxWrEys/3qsF1Jrs7sGH+WbyGvx4SDV1qreEg7/weFVF/mxfUJjsXIzFLSHdca
	 akWAXCRQKyhN37+eQARuTcsCCYFnxbOTzCUy1BZWe+OQXpy3TbFILPAjZmFxyKqpQHHYG
	 6ufO+f9YPrsFkTosz4DIxOjY8qm2MPTKQpSqXZzYDBqfZWBHnToeTfY3q4+jB9kihBXo2
	 wETvt1cAPW39YbGEM/vZWOw+69DtWv4k22Xd/qdzVbp11aZBC2JY2RYitiiGl68XReFVb
	 N/3zYGTvYEzAXrA6ARkcewDPbmhVhY7kbiaZrcmQDjIhERB5bk0w1yZ7/dT+A+lZ5ig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=GV6TlDcY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.40
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013040.outbound.protection.outlook.com [52.101.83.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB5D8606A327
	for <ntb@lists.linux.dev>; Mon, 14 Dec 2026 17:43:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB5D8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=GV6TlDcY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dcskJQ6fj/0nOz/3R1vUCqikMErYvXninQpfXEqE9PGOterhfrzOgsgF00o4SC10LlgOQkguhu2IJjmo5W3GApZwzJhxWkb34OsmGgYsj8YlPe77AFJg+O43VwY5uw6sW6gBswlUz+u2MNhpKzzyHGtc6U3i/aUr0LWDlpmo2+fhKYBTYqJ+4WzVf1avdnuX+i6nTBdRaDaOB+no1nADBG8f8TpzCp64+AwVlfJ2Q59jTHbOykGef9jbe7u3zuc0J+rwBSncV4BKfEvOmAEJerOgBor9kpSW7wisfKTKEs08FXNEsD0ZqZeKJYocY1qKB24g0LCgbS7G+/CjNr3XuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uqzS2vMHMHRvaM3Cxkk2RYdUJaDQC8Uxvmdr5CcLPzs=;
 b=TU6FVsGC8WEohJsRVZ62t1bpo30siUn4nSbdaDom4p06G2GapFmriEFDiX0JEfVtIEkKFwSgX945yUhAib3ietepKVvsmcGJF1MfjA+01IJIU90KXiNC3+iwvw9nP9Famyfjx+NYRorWFR0ZD3HiTXlOH2vAZEtrwwTQ6DajjmpXJrTa3+ZctWqSqqarjGlb8tPNC/3V5YC6N8WOlPAAdUMYErTlysZwr4MmDi7KBDK0axR1v/ef/NXuHUYR7Yfmw/osKEvZyMnajYKO2y1rO0PcWWB33XVw7gS/qYL89A2+9YPsz+YSP604zAntNCzDLd6P4FhwMebE4KUnAFyzFw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uqzS2vMHMHRvaM3Cxkk2RYdUJaDQC8Uxvmdr5CcLPzs=;
 b=GV6TlDcY7/glAxQrUjm2GNUwQ8LGFqGxIYpTLRo23iKi52nduYSwSUHiRZKiPMuzHnZ95VnEeAdXYxz03VlyI0lc0bRvIAmclV7AFLQ3cRwwRwHpFrQ8mAQSZY0pCgiY0mb+6klC3Xp5/o4Pu0DyY96dM52paeU9UISNGGPqmzzd+s+buLs4bECaLYbM+Hv3pVGEVwp9pHINOLBmQ3rZukQdFTxiM7KLTtWdBz66R3Oi8dMU/zj/sxoKOqoYbQHCuBQYF18PHTNJtZlSF63ybgeeay27qk6qm1sv5XOkv18aSuzXoReskiqnxe4Q+veU1nZJCRHrdgtt9zRR6uD4NA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by BESPR04MB491983.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 17:43:16 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 17:43:16 +0000
Date: Mon, 14 Dec 2026 11:43:07 -0600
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
Subject: Re: [PATCH v2 01/11] PCI: endpoint: pci-epf-vntb: Cache spad_offset
 in epf_ntb and bounds-check scratchpad index
Message-ID: <ayAqq3GI1tcEFtFw@SMW015318>
References: <20261213162627.3282537-1-lee@kernel.org>
 <20261213162627.3282537-2-lee@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213162627.3282537-2-lee@kernel.org>
X-ClientProxiedBy: PH8PR07CA0008.namprd07.prod.outlook.com
 (2603:10b6:510:2cd::16) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|BESPR04MB491983:EE_
X-MS-PublicTrafficType: Email
client-request-id: 7cfedc54-54b0-4788-9358-a5ab23bb63ac
request-id: 75b26f10-9077-4d65-1239-08df5a09bbd2
X-MS-Office365-Filtering-Correlation-Id: 75b26f10-9077-4d65-1239-08df5a09bbd2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|7416014|19092799006|10067099003|6133799003|261102123227099003|261021123027099003|261026140227099003|261021121427099003|261022105027099003|261028144727099003|261009223027099003|261026121527099003|11063799006|4143699003|56012099006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	1VCOI2xErtT1TgBNwmezi4U3Mi7p/CB9kYOdMW/ESDK6fr4GO6jLC+aXYAM0OQ98tMHfK5oLc3l8jAe2ImLZrV/DsHeyYcgXn0L11k54nPgxhIhu8tnPlKl76oEOJPY6HSBx0QcnwVSsHnoy/eumPt0+WFxweftvd0mUWk19N0wEA1xDLurhkdZqro8DuAz8A/XbQdkZ9k+3YRCiKc0yFSSOZjK5PtdM45FL193kAEg+IhEZugYe6xREqtl+4AGuZxWQY2FwxJnbfH48boY/p9WmApfjOtN+l+GqHVQAMfaXVsPkXqFhlUr7Q/O/RK+N0xKLaXPEy6M5hLmMgwIZNZUxs3kurFtddy9AhRovjKoMz2SSpnTusxyBG3agozlk8roapjOgTfVdjyeYrlcOhRamztT8fIHM0c6gRkgTwleuY6/Hm8X4JPthqvAHeMPP5GXtkehrgyqTszUEf3i9K4pBocFJHE7ijocVHsjRPtfgKFjiwopl3WKA1sl5MvqimIYbYlW+GDu6eVWnkuX3acrYCC4DI6YzMVQbKDul1bEoKuEHuldTBDCTi866zlM/h/cUGUbC+P7g59tqg8weru/r65swvBTUuEv12T7/B2Y=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(7416014)(19092799006)(10067099003)(6133799003)(261102123227099003)(261021123027099003)(261026140227099003)(261021121427099003)(261022105027099003)(261028144727099003)(261009223027099003)(261026121527099003)(11063799006)(4143699003)(56012099006)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?cs4+hesOHS8xYTlsL4bIVsAZPuE1BA/ebrO6fvTw4kiHnJIO11KR5UBiB312?=
 =?us-ascii?Q?jX7xOLDLgnzS9+CQ8QyRiD/9o3iqRPs9kltvmlUljcIxvmumDY8lPMGQJzxU?=
 =?us-ascii?Q?2W93T495LuAAoc9xPdV6BsnJ8uIGjNm/ePakWHJw5T1/4sFhtgDjAYrHI/nq?=
 =?us-ascii?Q?urdQ6kTBT7jlibVum72H6g7x1UWC4T37x7RSBa6ovWWtHFys1TSRoDOM50PI?=
 =?us-ascii?Q?PgQ50g0pJw+2w41FtKaNvxkbpxDo4Ml7wfgJuwYIkhH18j/BIDnqx6WgihPb?=
 =?us-ascii?Q?4dGbGW+AS2iVAlc50x7ZVe+Gdiy9KxCjuuHHQQCCsM+ikx4gliCSC6RMx7pc?=
 =?us-ascii?Q?mpN3tnmGUrBQh1YD8UJ29Z2gPZNa0ASmGqA2BKlfGANgnasUBnZuuEWWJRjE?=
 =?us-ascii?Q?8DECR8vc7NAJ5SH7xBXxkMhMQ0sszX43r7ziwZNkBF7jLFeUgMxoZvkXhUtO?=
 =?us-ascii?Q?b1TyWGqy8o3VS09rb6t5B1qScPvlHyYjoWPpEb9JcZiozTOHs2o3yY7w/hg6?=
 =?us-ascii?Q?8duvTZaQEXpRn9FFjqIZdQ+cT0ytPEojJz2XUT4/yZunIrvVk3+Vhou5sVST?=
 =?us-ascii?Q?o9K/lNku9a4NodOSyH9Cl+TxxnYJ68YbpWtWl3/oe6B+gLmZxxChpce23c9V?=
 =?us-ascii?Q?96g2Uita1RtKqN01De3LPs+QSrUXVNiKePaDU+zYfdSDwsTB9yLlMj2jCWSe?=
 =?us-ascii?Q?JEcFkxPzF13pGqcYvlDoPMXemQai6SJ76Lyq7iQkr/V1IJv/yxamsYHX1RLu?=
 =?us-ascii?Q?AWc4lhMWGUkaAFjg2I6xB8ZZlN2iOm734Wwx0cc6mvaQsgORPdN5tFTw4XrX?=
 =?us-ascii?Q?oQYf0Ijag7w/aOKpMJNymQrmREVL/c8rY3YKNhxNcQtwzPUD80Nhp7mZBkFX?=
 =?us-ascii?Q?iil3yaawEbU5PWqgq+ZKdLL7ho1N5D3qv30OcSUeuo8k/RWj+exWuMSaspl1?=
 =?us-ascii?Q?7UWRYeE9TaOxWlRyXij/OUeQnV1XYn+QF8kZm5bNT4KegHxXn5aS2YZvQ2Y9?=
 =?us-ascii?Q?/pod/UaADVq9tP48C5eEdfji95DM55RYoVf0sXCF16EDgcJgYgeAaL8YXdad?=
 =?us-ascii?Q?ZY/ORkfwjtT9d/KMLNfNIJ+/T/tSA8LDw7CZnUcCtaEM3gY1tj32pks6DLpl?=
 =?us-ascii?Q?iuUk8SHBe3aB23pziUIhpEZBibI5eqeHfnXXQsW3eY4SMRQlwoVNQnKYt7BM?=
 =?us-ascii?Q?3bakZAUD3XnThci6vs7OPlZDqNOkdzp3h4z7tyGSqHI5L3EWm+Jo7/33xBxQ?=
 =?us-ascii?Q?bDBuNLH4aD6dRE4rxSOYhUCEtLYsl3Ogw8ZD4nW6r7T9Eni+mPOmvTgQjI1N?=
 =?us-ascii?Q?XnokP1TBtcEw/NlH7BLRPwsCYvKQSXecr+CMZ9vNSOF1zJNSYN2Fdf2sZB6H?=
 =?us-ascii?Q?76/VxcfMeizf4Pq5sM+edYBAUphKxMDPv+g78J8A4gM0NA0jbKLp8Ts1yUnB?=
 =?us-ascii?Q?D9RTcacCARsjIT9bkLDiy0mM2VdmVArxFjadHsSR502D8OlcTMFqKbHv7qBy?=
 =?us-ascii?Q?LIWnOG4elEEYiGQklNwn17wnjSv0uLEBwrWbx/rN2ZjRgMYx9SUWt6dArcC1?=
 =?us-ascii?Q?bvAkbTBFdHh2m3CW9j74BCPgG6Nmh/59eKTKYl1TxlxnIckoCg1KCqQUSZYM?=
 =?us-ascii?Q?DVIvJyyV9LYjsAVme8ozTWVvjoiClTNQmaDizqwTORDDDRxU4wHYYZqcnABk?=
 =?us-ascii?Q?uHCmimGKRs1lMxaoY7IuCX6TlJpst4DJjOR0mLFTa0bGViY+SNbrjCAzp5k8?=
 =?us-ascii?Q?umd6pdHGAbOQ3rwCFFkJselnAW+GCmikktWhTtOX9KuAfSyyFV3J?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 75b26f10-9077-4d65-1239-08df5a09bbd2
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 17:43:16.4359
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: a2FB13GqzutFq+P5a2ExfEt1TPRchf8gnH4YKhwFhMuAP5qZnbvhD7rjnMoxOuvgewQsKNDklQ8pQFOC84muX4iMLpfkwAEyo6G2UGIhmk/7WpspkZL/SC8qEXqWqMvc
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BESPR04MB491983

On Sun, Dec 13, 2026 at 04:24:57PM +0000, Lee Jones wrote:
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

Do you see my comments at v1

https://lore.kernel.org/linux-pci/axw3Z4ib4w7TWWXC@SMW015318/

Frank

>
> v1 => v2:
>  - Rebase onto latest linux-next (no functional change)
>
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
> +	return readl(base + off + ct + idx * sizeof(u32));
>  }
>
>  static int vntb_epf_spad_write(struct ntb_dev *ndev, int idx, u32 val)
>  {
>  	struct epf_ntb *ntb = ntb_ndev(ndev);
> -	struct epf_ntb_ctrl *ctrl = ntb->reg;
> -	int off = ctrl->spad_offset, ct = ctrl->spad_count * sizeof(u32);
> +	u32 off = ntb->spad_offset;
> +	size_t ct = (size_t)ntb->spad_count * sizeof(u32);
>  	void __iomem *base = (void __iomem *)ntb->reg;
>
> +	if (idx < 0 || idx >= ntb->spad_count)
> +		return -EINVAL;
> +
>  	writel(val, base + off + ct + idx * sizeof(u32));
>  	return 0;
>  }
> @@ -1587,22 +1594,24 @@ static int vntb_epf_spad_write(struct ntb_dev *ndev, int idx, u32 val)
>  static u32 vntb_epf_peer_spad_read(struct ntb_dev *ndev, int pidx, int idx)
>  {
>  	struct epf_ntb *ntb = ntb_ndev(ndev);
> -	struct epf_ntb_ctrl *ctrl = ntb->reg;
> -	int off = ctrl->spad_offset;
> +	u32 off = ntb->spad_offset;
>  	void __iomem *base = (void __iomem *)ntb->reg;
> -	u32 val;
>
> -	val = readl(base + off + idx * sizeof(u32));
> -	return val;
> +	if (idx < 0 || idx >= ntb->spad_count)
> +		return 0;
> +
> +	return readl(base + off + idx * sizeof(u32));
>  }
>
>  static int vntb_epf_peer_spad_write(struct ntb_dev *ndev, int pidx, int idx, u32 val)
>  {
>  	struct epf_ntb *ntb = ntb_ndev(ndev);
> -	struct epf_ntb_ctrl *ctrl = ntb->reg;
> -	int off = ctrl->spad_offset;
> +	u32 off = ntb->spad_offset;
>  	void __iomem *base = (void __iomem *)ntb->reg;
>
> +	if (idx < 0 || idx >= ntb->spad_count)
> +		return -EINVAL;
> +
>  	writel(val, base + off + idx * sizeof(u32));
>  	return 0;
>  }
> --
> 2.56.1.987.g2ec0ab4260-goog
>
