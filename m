Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797696112;
	b=oMmXQ0pKYF7WvBkIiakv8MWl5054VKAHKIwVBq8QKvoy9weVxmPmcSmnvBG5cZFKfR/T
	 lcDUfCQTnL/z11OxoWlck93IiiUBeExmxgGX0sCH3x9aVDIi4NWNZIzXcMdtCHhQv+MeD
	 bE2c1243cCW02v+gadsW32X/TEjn4uZbiMuKrs8edYXh0/1Zq4AKBTgl/zNwO9wJJIBQI
	 34Hwm3rAVKIlkuRWcksVJTArTBsY2dlFS7TWqGplokZJaAnaQDLGpxEVdDPeaTEjBtQ51
	 ooZ1XcTCAizvdq12271IiYA6X/WWjmmCQqeToSEPUC5jMT0w3uBO0RxOGTJ90riKTHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797696112;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kJtXp249ZZA82lslunS0oABssh7/r5Ct6+WPBqoYpWU=;
	b=msfKO4xdjHICtOugwiZzRjAKwC+FgAdUlhAhfCorSQu61tdYE9o6GKvoSXPezccIPgN+
	 6UbhyE0Q1V0+kCMPq/sSv1X4Az1yLpWq2bP8Smu1egCu5KVBedF1eNmqfwd2VeplQQjzy
	 pNtLzLOYvmGkAsxXfWmqnr5jtBMPd6w5D9BgL+2aYvaAXr7E6o9yrdwOixp0W9dldwE14
	 PiYG956SLvLynUuouuw0gEBdUyTeD00xs6Jw4U8xe7t/rYFhrP1AiKrVoedRVKUL6RWsw
	 rl0eCXj4UV/sHgwo44ePe+bhGfrxGYhowlguPTBAJVtJA+7uKIdZC2pkT8W1CSqVF5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bwc7RwkC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F8C1606A336;
	Sat, 19 Dec 2026 16:01:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bwc7RwkC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6EF51F000D9;
	Sat, 19 Dec 2026 16:01:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797696112;
	bh=kJtXp249ZZA82lslunS0oABssh7/r5Ct6+WPBqoYpWU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bwc7RwkCHVmcupSBQr3iStT9yvkv0+ysOjvsVSJEouCEwe1C5dP4V229YFqwIdJw4
	 x9/z/Mz/LiJ+dZT8PKdTscFcEEOHUz9mDctQQCmIn6OgjLzjyTVT+Eknf/rSG5D/UW
	 roKM1AqZRGVNWB2l8xbxPnuqDDpxDvcyRgH1b0H+0ediIKqU0ndCjxN7JO7bf2Wg3N
	 y40MZYTtK6rOpkC9cXcTgRp0JA+jC5X5heMpUvaoiQqcNL/U7gBQvABd6RHDIkwQ6l
	 jQBy6rGHVSJWh/aUWS2yAJWgcVmx3tITMyGdwSX5ATsxOzn9cHn54eySG1F/1Mh1j1
	 vgtHfQRg27oNA==
From: Sasha Levin <sashal@kernel.org>
To: Jonathan Corbet <corbet@lwn.net>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Willy Tarreau <w@1wt.eu>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Theodore Ts'o <tytso@mit.edu>,
	David Hildenbrand <david@kernel.org>,
	workflows@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] docs: submitting-patches: ask bug fixes for their user-visible impact
Date: Sat, 19 Dec 2026 11:01:49 -0500
Message-ID: <20261219160149.4150280-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261116200515.352387-1-sashal@kernel.org>
References: <20261116200515.352387-1-sashal@kernel.org>
X-Mailing-List: workflows@vger.kernel.org
List-Id: <workflows.vger.kernel.org>
List-Post: <mailto:workflows@vger.kernel.org>
List-Help: <mailto:workflows+help@vger.kernel.org>
List-Subscribe: <mailto:workflows+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:workflows+unsubscribe@vger.kernel.org>
List-Owner: <mailto:workflows+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Ping?

-- 
Thanks,
Sasha
